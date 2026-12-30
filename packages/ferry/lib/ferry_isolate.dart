import 'dart:async';
import 'dart:isolate';

import 'package:ferry/ferry.dart';
import 'package:ferry/src/isolate/isolate_commands.dart';
import 'package:ferry/src/isolate/request_response_message.dart';
import 'package:meta/meta.dart';

/// a top-level or static function,
/// which asynchronously creates a ferry client, given a some params.
/// the messageMainPort can be used to send arbitrary messages from the isolate to main
/// from example for token refresh. You can also create a ReceivePort here and send
/// its sendPort to the messageHandler for establishing a two-way communication.
/// if you don't pass a messageHandler, the sendMessageToMessageHandler SendPort will be null.
typedef InitClient<InitParams> = Future<TypedLinkWithCacheAndRequestController>
    Function(
  InitParams params,
  SendPort? sendMessageToMessageHandler,
);

/// A [TypedLink} that executes requests of a [Client] in
/// another isolate to avoid jank on heavy requests
class IsolateClient extends TypedLink {
  late final ReceivePort? _messageHandlerReceivePort;

  late final SendPort commandSendPort;

  IsolateClient._();

  /// Create a new [IsolateClient]. The IsolateClient will spawn a new Isolate,
  /// and create a standard [Client] on this Isolate given the passed [InitClient]
  /// function.
  /// initClient must a static or top-level function in order to be send over the isolate.
  /// if the initClient function needs params (e.g. a path for the HiveBox,
  /// since you cannot call path_provider on to other isolate without jumping through hoops),
  /// you can pass these params here.
  /// Note that params must only contain types that can be sent over Isolates.
  /// This essentials means, only data that you could also serialize to JSON.
  /// Note: isolates are not supported on the web. On the web, please use the standard Client.
  ///
  /// The [onError], [onExit] and [errorsAreFatal] parameters are forwarded to the [Isolate.spawn] method.
  ///
  /// If [initClient] throws, the returned future completes with the
  /// `toString()` of that error and the isolate exits. If the isolate exits
  /// before the client is created, the returned future completes with a
  /// [StateError].
  static Future<IsolateClient> create<InitParams>(
    InitClient<InitParams> initClient, {
    required InitParams params,
    void Function(Object?)? messageHandler,
    SendPort? onError,
    SendPort? onExit,
    bool errorsAreFatal = false,
  }) async {
    final client = IsolateClient._();

    final mainReceivePort =
        ReceivePort('package:ferry/ferry_isolate.dart:main');

    // setup custom messages from isolate -> main if necessary
    if (messageHandler != null) {
      client._messageHandlerReceivePort =
          ReceivePort('package:ferry/ferry_isolate.dart:messageHandler');
      client._messageHandlerReceivePort!.listen(messageHandler);
    } else {
      client._messageHandlerReceivePort = null;
    }

    try {
      // The isolate starts paused, so that it cannot exit before the exit
      // listener is added.
      final isolate = await Isolate.spawn<_IsolateInit<InitParams>>(
        _isolateClientEntryPoint,
        _IsolateInit<InitParams>(
          initClient,
          mainReceivePort.sendPort,
          client._messageHandlerReceivePort?.sendPort,
          params,
        ),
        paused: true,
        errorsAreFatal: errorsAreFatal,
        onError: onError,
        onExit: onExit,
      );
      // An isolate that exits sends null. Without this, the first message
      // would never arrive if the isolate exits while it creates the client,
      // for example after an uncaught error with errorsAreFatal.
      isolate.addOnExitListener(mainReceivePort.sendPort);
      isolate.resume(isolate.pauseCapability!);

      // the first message is the SendPort for the commands, the error that
      // initClient threw, or null
      final Object? firstMessage = await mainReceivePort.first;
      isolate.removeOnExitListener(mainReceivePort.sendPort);
      if (firstMessage is RequestResponse) {
        assert(firstMessage.type == RequestResponseType.error);
        Error.throwWithStackTrace(
          firstMessage.exception!,
          firstMessage.stackTrace ?? StackTrace.current,
        );
      }
      if (firstMessage == null) {
        throw StateError('The isolate exited before the client was created.');
      }
      assert(firstMessage is SendPort,
          'internal error: the first message sent must be the SendPort');
      client.commandSendPort = firstMessage as SendPort;
    } catch (_) {
      // no client is returned, so nobody else could close this port
      client._messageHandlerReceivePort?.close();
      rethrow;
    } finally {
      mainReceivePort.close();
    }

    return client;
  }

  /// Create a new [IsolateClient] by attaching to an already existing [Client]
  /// running in another Isolate.
  ///
  /// This is intended for the 'Add-to-app' use case and especially the Multiple
  /// Flutters scenario where each Flutter instance is run in a separate
  /// isolate.
  ///
  /// After the IsolateClient has been created in the first FlutterEngine the
  /// [commandSendPort] can be stored in an IsolateNameServer. In subsequent
  /// engines from the same FlutterEngineGroup, the port can be looked up
  /// from the IsolateNameServer and supplied to this function.
  ///
  /// Example:
  /// ```dart
  /// void main() async {
  ///   WidgetsFlutterBinding.ensureInitialized();
  ///
  ///   final gqlClient = await IsolateClient.create(
  ///     ...
  ///     messageHandler: (msg) {
  ///       ...
  ///     }
  ///   );
  ///   IsolateNameServer.registerPortWithName(gqlClient.commandSendPort, "name");
  /// }
  ///
  /// @pragma("vm:entry-point")
  /// void other() async {
  ///   WidgetsFlutterBinding.ensureInitialized();
  ///
  ///   final port = IsolateNameServer.lookupPortByName("name")!;
  ///   final gqlClient = IsolateClient.attach(port);
  ///
  ///   runApp(...)
  /// }
  /// ```
  ///
  /// NOTE: all messages from the Client will need to be handled by the
  /// messageHandler in the Isolate where the client was initially created.
  @experimental
  static IsolateClient attach(SendPort commandSendPort) {
    final client = IsolateClient._();
    client.commandSendPort = commandSendPort;
    client._messageHandlerReceivePort = null;
    return client;
  }

  @override
  Stream<OperationResponse<TData, TVars>> request<TData, TVars>(
      OperationRequest<TData, TVars> request,
      [NextTypedLink<TData, TVars>? forward]) {
    _debugAssertUpdateResultTransferrable(request);

    return _handleStreamCommand<OperationResponse<TData, TVars>>(
        (sendPort) => RequestCommand(sendPort, request),
        (response, sink) => sink.add(OperationResponse<TData, TVars>(
              operationRequest: response!.operationRequest,
              linkException: response.linkException,
              graphqlErrors: response.graphqlErrors,
              dataSource: response.dataSource,
              extensions: response.extensions,
              data: response.data,
            )));
  }

  /// Runs a command that answers with a stream of events.
  ///
  /// Like the streams of [Client], the returned stream does nothing until it
  /// is listened to: only then is the command sent to the isolate. A stream
  /// that is never listened to costs nothing on either side.
  Stream<T> _handleStreamCommand<T>(
      IsolateCommand Function(SendPort sendPort) streamCommandFunc,
      void Function(T?, Sink<T>) onData) {
    late final StreamController<T> controller;
    late final ReceivePort receivePort;
    late final StreamSubscription<Object?> subscription;
    // true once the isolate has no stream (left) to cancel
    var finished = false;

    void finish() {
      finished = true;
      receivePort.close();
      controller.close();
    }

    controller = StreamController<T>(
      onListen: () {
        receivePort = ReceivePort();
        subscription = receivePort.listen((message) {
          final response = message as RequestResponse<T>;
          switch (response.type) {
            case RequestResponseType.error:
              controller.addError(response.exception!, response.stackTrace);
              break;
            case RequestResponseType.data:
              onData(response.data, controller);
              break;
            case RequestResponseType.done:
              finish();
              break;
          }
        });
        try {
          commandSendPort.send(streamCommandFunc(receivePort.sendPort));
        } catch (error, stackTrace) {
          // the command contains something that can't be sent to another
          // isolate
          controller.addError(error, stackTrace);
          finish();
        }
      },
      onPause: () => subscription.pause(),
      onResume: () => subscription.resume(),
      onCancel: () {
        if (finished) return null;
        // The command port delivers in order, so the isolate handles this
        // after the command that started the stream, however early the
        // listener cancels.
        commandSendPort.send(CancelStreamCommand(receivePort.sendPort));
        receivePort.close();
        return subscription.cancel();
      },
    );

    return controller.stream;
  }

  void _debugAssertUpdateResultTransferrable<TData, TVars>(
      OperationRequest<TData, TVars> request) {
    assert(() {
      if (request.updateResult != null) {
        final receivePort = ReceivePort();
        try {
          receivePort.sendPort.send(request.updateResult);
        } catch (e) {
          return false;
        } finally {
          receivePort.close();
        }
      }
      return true;
    }(),
        '''tried to send a non-serializable updateResult function to the isolate.
         to make sure that updateResult can be sent, try to make it a top-level or static function. 
         see https://api.flutter.dev/flutter/dart-isolate/SendPort/send.html for more details''');
  }

  /// read the given query from the cache. returns null if the result of the
  /// query is not cached
  Future<TData?> readQuery<TData extends Object, TVars>(
      OperationRequest<TData, TVars> request,
      {bool optimistic = true}) {
    return _handleSingleResponseCommand((sendPort) =>
        ReadQueryCommand(sendPort, request, optimistic: optimistic));
  }

  Future<void> writeQuery<TData extends Object, TVars>(
    OperationRequest<TData, TVars> request,
    TData response, {
    OperationRequest<TData, TVars>? optimisticRequest,
  }) {
    return _handleSingleResponseCommand((sendPort) =>
        WriteQueryCommand(sendPort, request, response, optimisticRequest));
  }

  Future<void> clearCache() {
    return _handleSingleResponseCommand(
        (sendPort) => ClearCacheCommand(sendPort));
  }

  /// run garbage collection on the cache
  Future<Set<String>> gcCache() {
    return _handleSingleResponseCommand((sendPort) => GcCommand(sendPort));
  }

  Future<void> evict(String dataID,
      {String? fieldName,
      Map<String, dynamic>? args,
      OperationRequest? optimisticRequest}) {
    return _handleSingleResponseCommand((sendPort) => EvictDataIdCommand(
        sendPort, dataID, fieldName, args, optimisticRequest));
  }

  Future<TData?> readFragment<TData, TVars>(
      FragmentRequest<TData, TVars> request,
      {bool optimistic = true}) {
    return _handleSingleResponseCommand(
      (sendPort) =>
          (ReadFragmentCommand(sendPort, request, optimistic: optimistic)),
    );
  }

  /// watches the given fragment from the cache, no network request will be performed
  Stream<TData?> watchFragment<TData, TVars>(
      FragmentRequest<TData, TVars> request,
      {bool optimistic = true}) {
    return _handleStreamCommand<TData?>(
      (sendPort) =>
          WatchFragmentCommand(sendPort, request, optimistic: optimistic),
      (data, sink) => sink.add(data),
    );
  }

  /// watches the given query from the cache only, no network operations will be performed
  Stream<TData?> watchQuery<TData, TVars>(
      OperationRequest<TData, TVars> request,
      {bool optimistic = true}) {
    return _handleStreamCommand<TData?>(
      (sendPort) =>
          WatchQueryCommand(sendPort, request, optimistic: optimistic),
      (data, sink) => sink.add(data),
    );
  }

  Future<void> writeFragment<TData, TVars>(
      FragmentRequest<TData, TVars> request, TData data,
      {OperationRequest<TData, TVars>? optimisticRequest}) {
    return _handleSingleResponseCommand(
      (sendPort) => WriteFragmentCommand(
        sendPort,
        request,
        data,
        optimisticRequest,
      ),
    );
  }

  Future<void> removeOptimisticPatch(OperationRequest request) {
    return _handleSingleResponseCommand(
        (sendPort) => RemoveOptimisticPatch(sendPort, request));
  }

  Future<void> clearOptimisticPatches() {
    return _handleSingleResponseCommand(
        (sendPort) => ClearOptimisticPatchesCommand(sendPort));
  }

  @override
  Future<void> dispose() async {
    try {
      await _handleSingleResponseCommand<void>(
          (sendPort) => DisposeCommand(sendPort));
    } finally {
      _messageHandlerReceivePort?.close();
    }
    return super.dispose();
  }

  /// returns all top-level keys in the cache
  Future<Iterable<String>> getCacheKeys() {
    return _handleSingleResponseCommand(
        (sendPort) => CacheKeysCommand(sendPort));
  }

  /// evicts to top level selections from the cache
  /// e.g. a query like
  /// ```graphql
  ///  query GetPerson {
  ///     person(id: "1") {
  ///        id
  ///        name
  ///     }
  ///  }
  ///  ```
  ///  would evict the field `Query`->`person({id:"1"})`
  ///  Consider calling gcCache() after this to remove orphaned data
  Future<void> evictOperation(OperationRequest request) {
    return _handleSingleResponseCommand(
        (sendPort) => EvictOperationCommand(sendPort, request));
  }

  /// adds a request to the requestController of the client on the isolate
  /// this is useful for re-fetch and pagination
  /// see https://ferry.gql-dart.dev/docs/pagination
  Future<void> addRequestToRequestController<TData, TVars>(
      OperationRequest<TData, TVars> request) {
    _debugAssertUpdateResultTransferrable(request);
    return _handleSingleResponseCommand(
        (sendPort) => AddRequestToRequestControllerCommand(sendPort, request));
  }

  // helper function for commands that only ever receive one message
  // to reduce boilerplate.
  // The future completes with an error if the command throws on the isolate.
  Future<T> _handleSingleResponseCommand<T>(
      IsolateCommand Function(SendPort sendPort) commandBuilder) {
    final receivePort = ReceivePort();
    try {
      commandSendPort.send(commandBuilder(receivePort.sendPort));
    } catch (error, stackTrace) {
      // the command contains something that can't be sent to another isolate
      receivePort.close();
      return Future.error(error, stackTrace);
    }
    return receivePort.first.then((value) {
      receivePort.close();
      if (value is RequestResponse && value.type == RequestResponseType.error) {
        return Future.error(value.exception!, value.stackTrace);
      }
      return value as T;
    });
  }

  /// flushes the store, persisting all pending changes to the disk
  Future<void> flushStore() {
    return _handleSingleResponseCommand((sendPort) => FlushCommand(sendPort));
  }
}

// initialization message, send when creating the client
class _IsolateInit<T> {
  final InitClient<T> initClient;
  final SendPort mainSendPort;
  final SendPort? messageHandlerSendPort;
  final T params;

  _IsolateInit(this.initClient, this.mainSendPort, this.messageHandlerSendPort,
      this.params);
}

/// this is the entry point called by Isolate.spawn
void _isolateClientEntryPoint<T>(_IsolateInit<T> init) async {
  //get the sendPort for isolate -> main communication
  final sendPort = init.mainSendPort;

  // create the real ferry client given the passed [InitClient] function
  final TypedLinkWithCacheAndRequestController client;
  try {
    client = await init.initClient(
      init.params,
      init.messageHandlerSendPort,
    );
  } catch (error, stackTrace) {
    // IsolateClient.create waits for the first message. Without a client
    // this isolate has no use, and whatever initClient left open would keep
    // it alive.
    sendPort.send(RequestResponse<Never>.error(error.toString(), stackTrace));
    Isolate.exit();
  }

  // create a receivePort for main -> isolate communication
  final mainToIsolateStream = ReceivePort();
  //send the sendPort to the main isolate
  sendPort.send(mainToIsolateStream.sendPort);

  mainToIsolateStream.listen((message) {
    assert(message is IsolateCommand,
        'internal error: expected IsolateCommand, got $message');
    handleIsolateCommand(
        message as IsolateCommand, client, mainToIsolateStream);
  });
}
