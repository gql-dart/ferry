import 'dart:async';
import 'dart:isolate';
import 'package:ferry/ferry.dart';
import 'package:ferry/src/isolate/request_response_message.dart';
import 'package:meta/meta.dart';

@internal
abstract interface class IsolateCommand {
  SendPort sendPort;

  IsolateCommand(this.sendPort);

  FutureOr<void> handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort);
}

/// Runs [command] on the isolate of the client.
///
/// A command that throws still answers on its [IsolateCommand.sendPort], with
/// a [RequestResponse.error]. Without that answer, the future or stream that
/// the `IsolateClient` returned for the command would never complete.
@internal
void handleIsolateCommand(
  IsolateCommand command,
  TypedLinkWithCacheAndRequestController link,
  ReceivePort receivePort,
) {
  void sendError(Object error, StackTrace stackTrace) {
    command.sendPort
        .send(RequestResponse<Never>.error(error.toString(), stackTrace));
  }

  try {
    final result = command.handle(link, receivePort);
    if (result is Future<void>) {
      unawaited(result.catchError(sendError));
    }
  } catch (error, stackTrace) {
    sendError(error, stackTrace);
    if (_answersWithStream(command)) {
      // the command has not started its stream, so nothing else would close
      // the stream of the IsolateClient
      command.sendPort.send(RequestResponse<Never>.done());
    }
  }
}

bool _answersWithStream(IsolateCommand command) =>
    command is RequestCommand ||
    command is WatchFragmentCommand ||
    command is WatchQueryCommand;

@internal
class DisposeCommand extends IsolateCommand {
  DisposeCommand(SendPort sendPort) : super(sendPort);

  @visibleForTesting
  bool killIsolate = true;

  @override
  Future<void> handle(TypedLinkWithCacheAndRequestController link,
      ReceivePort receivePort) async {
    receivePort.close();
    try {
      await link.dispose();
      sendPort.send(null);
    } catch (error, stackTrace) {
      // the isolate goes away either way, so the caller must still get an
      // answer
      sendPort.send(RequestResponse<Never>.error(error.toString(), stackTrace));
    }
    await Future.delayed(Duration.zero);

    if (killIsolate) {
      Isolate.current.kill();
    }
  }
}

/// The streams that currently run on this isolate, by the [SendPort] their
/// events are sent to. A [CancelStreamCommand] with the same port cancels
/// the stream.
final _activeStreams = <SendPort, StreamSubscription<void>>{};

void _handleStreamRequest<T>(SendPort sendPort, Stream<T> stream) {
  var isDone = false;
  final subscription = stream.listen((event) {
    try {
      sendPort.send(RequestResponse<T>.data(event));
    } catch (e, s) {
      /// this should only happen when the event is not serializable for some reason
      /// without this save guard, the client would never get an error
      sendPort.send(RequestResponse<T>.error(
          'error when trying so send event. error: $e source: ${_describeEvent(event)}: $e',
          s));
    }
  }, onError: (Object? error, StackTrace stack) {
    sendPort.send(RequestResponse<T>.error(error.toString(), stack));
  }, onDone: () {
    isDone = true;
    _activeStreams.remove(sendPort);
    sendPort.send(RequestResponse<T>.done());
  });
  if (!isDone) {
    _activeStreams[sendPort] = subscription;
  }
}

/// Cancels the stream that a [RequestCommand], [WatchQueryCommand] or
/// [WatchFragmentCommand] with the same [sendPort] started.
///
/// Commands arrive in the order they were sent, so this works however soon
/// after the stream command it is sent. It has no answer.
@internal
class CancelStreamCommand extends IsolateCommand {
  CancelStreamCommand(SendPort sendPort) : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    _activeStreams.remove(sendPort)?.cancel();
  }
}

String _describeEvent(Object? event) {
  if (event is OperationResponse) {
    return 'OperationResponse(data: ${event.data}, graphqlErrors: ${event.graphqlErrors}, linkException: ${event.linkException})';
  }
  return event.toString();
}

@internal
class RequestCommand<TData, TVars> extends IsolateCommand {
  final OperationRequest<TData, TVars> request;

  RequestCommand(SendPort sendPort, this.request) : super(sendPort);

  @override
  void handle(TypedLinkWithCacheAndRequestController client,
      ReceivePort globalReceivePort) {
    final stream = client.request<TData, TVars>(request);
    _handleStreamRequest(sendPort, stream);
  }
}

@internal
class WatchFragmentCommand<TData, TVars> extends IsolateCommand {
  final FragmentRequest<TData, TVars> request;
  final bool optimistic;

  WatchFragmentCommand(SendPort sendPort, this.request,
      {this.optimistic = true})
      : super(sendPort);

  @override
  void handle(TypedLinkWithCacheAndRequestController client,
      ReceivePort globalReceivePort) {
    final stream = client.cache
        .watchFragment<TData, TVars>(request, optimistic: optimistic);
    _handleStreamRequest<TData?>(sendPort, stream);
  }
}

@internal
class WatchQueryCommand<TData, TVars> extends IsolateCommand {
  final OperationRequest<TData, TVars> request;
  final bool optimistic;

  WatchQueryCommand(SendPort sendPort, this.request, {this.optimistic = true})
      : super(sendPort);

  @override
  void handle(TypedLinkWithCacheAndRequestController client,
      ReceivePort globalReceivePort) {
    final stream =
        client.cache.watchQuery<TData, TVars>(request, optimistic: optimistic);
    _handleStreamRequest<TData?>(sendPort, stream);
  }
}

@internal
class ClearCacheCommand extends IsolateCommand {
  ClearCacheCommand(SendPort sendPort) : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    link.cache.clear();
    sendPort.send(null);
  }
}

@internal
class ReadQueryCommand<TData, TVars> extends IsolateCommand {
  final OperationRequest<TData, TVars> request;
  final bool optimistic;

  ReadQueryCommand(SendPort sendPort, this.request, {this.optimistic = true})
      : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    final response = link.cache.readQuery(request, optimistic: optimistic);
    sendPort.send(response);
  }
}

@internal
class WriteQueryCommand<TData, TVars> extends IsolateCommand {
  final OperationRequest<TData, TVars> request;
  final TData response;
  final OperationRequest<TData, TVars>? optimisticRequest;

  WriteQueryCommand(
      SendPort sendPort, this.request, this.response, this.optimisticRequest)
      : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    link.cache.writeQuery(
      request,
      response,
      optimisticRequest: optimisticRequest,
    );
    sendPort.send(null);
  }
}

@internal
class ReadFragmentCommand<TData, TVars> extends IsolateCommand {
  final FragmentRequest<TData, TVars> request;
  final bool optimistic;

  ReadFragmentCommand(SendPort sendPort, this.request, {this.optimistic = true})
      : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    final fragment = link.cache.readFragment(request, optimistic: optimistic);
    sendPort.send(fragment);
  }
}

@internal
class WriteFragmentCommand<TData, TVars> extends IsolateCommand {
  final FragmentRequest<TData, TVars> request;
  final TData response;
  final OperationRequest<TData, TVars>? optimisticRequest;

  WriteFragmentCommand(
      SendPort sendPort, this.request, this.response, this.optimisticRequest)
      : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    link.cache.writeFragment(
      request,
      response,
      optimisticRequest: optimisticRequest,
    );
    sendPort.send(null);
  }
}

@internal
class EvictDataIdCommand extends IsolateCommand {
  final String dataId;
  final String? fieldName;
  final Map<String, dynamic>? args;
  final OperationRequest? optimisticRequest;

  EvictDataIdCommand(SendPort sendPort, this.dataId, this.fieldName, this.args,
      this.optimisticRequest)
      : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    link.cache.evict(
      dataId,
      fieldName: fieldName,
      args: args ?? const {},
      optimisticRequest: optimisticRequest,
    );
    sendPort.send(null);
  }
}

@internal
class GcCommand extends IsolateCommand {
  GcCommand(SendPort sendPort) : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    final ids = link.cache.gc();
    sendPort.send(ids);
  }
}

@internal
class RetainCommand extends IsolateCommand {
  final String entityId;

  RetainCommand(SendPort sendPort, this.entityId) : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    link.cache.retain(entityId);
    sendPort.send(null);
  }
}

@internal
class ReleaseCommand extends IsolateCommand {
  final String entityId;

  ReleaseCommand(SendPort sendPort, this.entityId) : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    link.cache.release(entityId);
    sendPort.send(null);
  }
}

@internal
class RemoveOptimisticPatch<TData, TVars> extends IsolateCommand {
  final OperationRequest<TData, TVars> request;

  RemoveOptimisticPatch(
    SendPort sendPort,
    this.request,
  ) : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    link.cache.removeOptimisticPatch(request);
    sendPort.send(null);
  }
}

class AddRequestToRequestControllerCommand<TData, TVasrs>
    extends IsolateCommand {
  final OperationRequest<TData, TVasrs> request;

  AddRequestToRequestControllerCommand(
    SendPort sendPort,
    this.request,
  ) : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    link.requestController.add(request);
    sendPort.send(null);
  }
}

@internal
class ClearOptimisticPatchesCommand extends IsolateCommand {
  ClearOptimisticPatchesCommand(SendPort sendPort) : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    link.cache.clearOptimisticPatches();
    sendPort.send(null);
  }
}

@internal
class CacheKeysCommand extends IsolateCommand {
  CacheKeysCommand(SendPort sendPort) : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    final keys = link.cache.store.keys;
    sendPort.send(keys);
  }
}

@internal
class IdentifyCommand<T> extends IsolateCommand {
  final T object;

  IdentifyCommand(SendPort sendPort, this.object) : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    final id = link.cache.identify(object);
    sendPort.send(id);
  }
}

@internal
class EvictOperationCommand<TData, TVars> extends IsolateCommand {
  final OperationRequest<TData, TVars> request;

  EvictOperationCommand(SendPort sendPort, this.request) : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    link.cache.evictOperation(request);
    sendPort.send(null);
  }
}

@internal
class FlushCommand extends IsolateCommand {
  FlushCommand(SendPort sendPort) : super(sendPort);

  @override
  void handle(
      TypedLinkWithCacheAndRequestController link, ReceivePort receivePort) {
    link.cache.store.flush();
    sendPort.send(null);
  }
}
