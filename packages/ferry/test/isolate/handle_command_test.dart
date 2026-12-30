import 'dart:async';
import 'dart:isolate';

import 'package:ferry/ferry.dart';
import 'package:ferry/src/isolate/isolate_commands.dart';
import 'package:ferry/src/isolate/request_response_message.dart';
import 'package:ferry_test_graphql2/fragments/__generated__/review_fragment.data.gql.dart';
import 'package:ferry_test_graphql2/fragments/__generated__/review_fragment.req.gql.dart';
import 'package:ferry_test_graphql2/queries/__generated__/human_with_args.data.gql.dart';
import 'package:ferry_test_graphql2/queries/__generated__/human_with_args.req.gql.dart';
import 'package:ferry_test_graphql2/queries/__generated__/human_with_args.var.gql.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:test/test.dart';

import 'handle_command_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<TypedLinkWithCacheAndRequestController>(),
  MockSpec<ReceivePort>(),
  MockSpec<SendPort>(),
  MockSpec<Cache>(),
])
void main() {
  group('handleCommand delegation to link', () {
    late TypedLinkWithCacheAndRequestController link;
    late SendPort sendPort;
    late ReceivePort receivePort;
    late Cache cache;

    setUp(() {
      link = MockTypedLinkWithCacheAndRequestController();
      sendPort = MockSendPort();
      receivePort = MockReceivePort();
      cache = MockCache();
      when(link.cache).thenReturn(cache);
    });

    test('can handle gc command', () {
      GcCommand(sendPort).handle(link, receivePort);

      verifyInOrder([
        cache.gc(),
        sendPort.send(argThat(isA<Set<String>>()
            .having((s) => s, 'set of removed ids should be empty', isEmpty)))
      ]);

      verify(link.cache);
      verifyNoMoreInteractions(cache);
      verifyNoMoreInteractions(link);
      verifyNoMoreInteractions(sendPort);
      verifyNoMoreInteractions(receivePort);
    });

    test('can handle evict command', () {
      EvictDataIdCommand(sendPort, 'human:1', 'field', null, null)
          .handle(link, receivePort);

      verifyInOrder([
        cache.evict(
          'human:1',
          fieldName: 'field',
          args: const {},
          optimisticRequest: null,
        ),
        sendPort.send(null)
      ]);
      verify(link.cache);
      verifyNoMoreInteractions(cache);
      verifyNoMoreInteractions(link);
      verifyNoMoreInteractions(sendPort);
      verifyNoMoreInteractions(receivePort);
    });

    test('can handle retain command', () {
      RetainCommand(sendPort, 'human:1').handle(link, receivePort);

      verifyInOrder([
        cache.retain(
          'human:1',
        ),
        sendPort.send(null)
      ]);
      verify(link.cache);
      verifyNoMoreInteractions(cache);
      verifyNoMoreInteractions(link);
      verifyNoMoreInteractions(sendPort);
      verifyNoMoreInteractions(receivePort);
    });

    test('can handle release command', () {
      ReleaseCommand(sendPort, 'human:1').handle(link, receivePort);

      verifyInOrder([
        cache.release(
          'human:1',
        ),
        sendPort.send(null)
      ]);
      verify(link.cache);
      verifyNoMoreInteractions(cache);
      verifyNoMoreInteractions(link);
      verifyNoMoreInteractions(sendPort);
      verifyNoMoreInteractions(receivePort);
    });

    test('can handle readQuery command', () {
      ReadQueryCommand(sendPort, GHumanWithArgsReq((b) => b..vars.id = '1'))
          .handle(link, receivePort);

      verify(cache.readQuery(GHumanWithArgsReq((b) => b..vars.id = '1')))
          .called(1);
      verify(sendPort.send(null)).called(1);
      verify(link.cache);
      verifyNoMoreInteractions(cache);
      verifyNoMoreInteractions(link);
      verifyNoMoreInteractions(sendPort);
      verifyNoMoreInteractions(receivePort);
    });

    test('a command whose future fails answers with an error', () async {
      handleIsolateCommand(_AsyncFailingCommand(sendPort), link, receivePort);
      verifyNoMoreInteractions(sendPort);

      await pumpEventQueue();

      verify(sendPort.send(argThat(_response(RequestResponseType.error)
              .having((p) => p.exception, 'exception', contains('async failed'))
              .having((p) => p.stackTrace, 'stackTrace', isNotNull))))
          .called(1);
      verifyNoMoreInteractions(sendPort);
    });

    test('a command that throws answers with an error', () {
      final req = GHumanWithArgsReq((b) => b..vars.id = '1');
      when(cache.readQuery(req)).thenThrow(StateError('cache failed'));

      handleIsolateCommand(ReadQueryCommand(sendPort, req), link, receivePort);

      verify(sendPort.send(argThat(_response(RequestResponseType.error)
              .having((p) => p.exception, 'exception', contains('cache failed'))
              .having((p) => p.stackTrace, 'stackTrace', isNotNull))))
          .called(1);
      verifyNoMoreInteractions(sendPort);
    });

    test('dispose command answers with an error if dispose throws', () async {
      when(link.dispose()).thenThrow(StateError('dispose failed'));
      final command = DisposeCommand(sendPort);
      command.killIsolate = false;

      await command.handle(link, receivePort);

      verify(sendPort.send(argThat(_response(RequestResponseType.error).having(
              (p) => p.exception, 'exception', contains('dispose failed')))))
          .called(1);
      verifyNoMoreInteractions(sendPort);
    });

    test('a stream command that throws answers with an error and done', () {
      final req = GHumanWithArgsReq((b) => b..vars.id = '1');
      when(link.request(req)).thenThrow(StateError('request failed'));

      handleIsolateCommand(RequestCommand(sendPort, req), link, receivePort);

      verifyInOrder([
        sendPort.send(argThat(_response(RequestResponseType.error).having(
            (p) => p.exception, 'exception', contains('request failed')))),
        sendPort.send(argThat(_response(RequestResponseType.done))),
      ]);
      verifyNoMoreInteractions(sendPort);
    });

    test(
        'a stream command whose stream cannot be listened to answers with an '
        'error and done', () {
      final req = GHumanWithArgsReq((b) => b..vars.id = '1');
      final responses = StreamController<
          OperationResponse<GHumanWithArgsData, GHumanWithArgsVars>>();
      // a single-subscription stream that already has a listener
      responses.stream.listen((_) {});
      when(link.request(req)).thenAnswer((_) => responses.stream);

      handleIsolateCommand(RequestCommand(sendPort, req), link, receivePort);

      verifyInOrder([
        sendPort.send(argThat(_response(RequestResponseType.error).having(
            (p) => p.exception,
            'exception',
            contains('already been listened')))),
        sendPort.send(argThat(_response(RequestResponseType.done))),
      ]);
      verifyNoMoreInteractions(sendPort);
    });

    test('can handle writeQuery command', () {
      WriteQueryCommand(
              sendPort,
              GHumanWithArgsReq((b) => b..vars.id = '1'),
              GHumanWithArgsData((b) => b
                ..human.id = '1'
                ..human.name = 'a'),
              null)
          .handle(link, receivePort);
      verifyInOrder([
        cache.writeQuery(
            GHumanWithArgsReq((b) => b..vars.id = '1'),
            GHumanWithArgsData((b) => b
              ..human.id = '1'
              ..human.name = 'a')),
        sendPort.send(null)
      ]);
      verify(link.cache);
      verifyNoMoreInteractions(cache);
      verifyNoMoreInteractions(link);
      verifyNoMoreInteractions(sendPort);
      verifyNoMoreInteractions(receivePort);
    });

    test('can handle clearCache command', () {
      ClearCacheCommand(sendPort).handle(link, receivePort);

      verifyInOrder([cache.clear(), sendPort.send(null)]);
      verify(link.cache);
      verifyNoMoreInteractions(cache);
      verifyNoMoreInteractions(link);
      verifyNoMoreInteractions(sendPort);
      verifyNoMoreInteractions(receivePort);
    });

    test('can handle readFragment command', () {
      final fragmentReq = GReviewFragmentReq((b) => b..idFields = {});
      ReadFragmentCommand(sendPort, fragmentReq).handle(link, receivePort);

      verifyInOrder([cache.readFragment(fragmentReq), sendPort.send(null)]);
      verify(link.cache);
      verifyNoMoreInteractions(cache);
      verifyNoMoreInteractions(link);
      verifyNoMoreInteractions(sendPort);
      verifyNoMoreInteractions(receivePort);
    });

    test('can handle writeFragment command', () {
      final fragmentReq = GReviewFragmentReq((b) => b..idFields = {});
      final data = GReviewFragmentData((b) => b..stars = 5);
      WriteFragmentCommand(sendPort, fragmentReq, data, null)
          .handle(link, receivePort);

      verifyInOrder([
        cache.writeFragment(fragmentReq, data, optimisticRequest: null),
        sendPort.send(null)
      ]);
      verify(link.cache);
      verifyNoMoreInteractions(cache);
      verifyNoMoreInteractions(link);
      verifyNoMoreInteractions(sendPort);
      verifyNoMoreInteractions(receivePort);
    });

    // TODO: handleCommand calls Isolate.exit directly, making it impossible to test
    // wrap the Isolate.exit command to make it testable
    test(
      'can handle dispose command',
      () async {
        final command = DisposeCommand(sendPort);
        command.killIsolate = false;
        await command.handle(link, receivePort);

        verify(link.dispose());
        verify(sendPort.send(null));
        verify(receivePort.close());
        verifyNoMoreInteractions(cache);
        verifyNoMoreInteractions(link);
        verifyNoMoreInteractions(sendPort);
        verifyNoMoreInteractions(receivePort);
      },
    );

    test('can handle request command', () async {
      final req = GHumanWithArgsReq((b) => b..vars.id = '1');
      final responses = StreamController<
          OperationResponse<GHumanWithArgsData, GHumanWithArgsVars>>();
      when(link.request(req)).thenAnswer((_) => responses.stream);

      RequestCommand(sendPort, req).handle(link, receivePort);

      verify(link.request(req));
      expect(responses.hasListener, isTrue);
      // nothing is sent before the stream has an event
      verifyNoMoreInteractions(sendPort);

      responses.add(OperationResponse(operationRequest: req));
      await responses.close();

      verifyInOrder([
        sendPort.send(argThat(isA<RequestResponse>()
            .having((p) => p.type, 'type', RequestResponseType.data))),
        sendPort.send(argThat(isA<RequestResponse>()
            .having((p) => p.type, 'type', RequestResponseType.done))),
      ]);
      verifyNoMoreInteractions(cache);
      verifyNoMoreInteractions(link);
      verifyNoMoreInteractions(sendPort);
      verifyNoMoreInteractions(receivePort);
    });

    test('cancel stream command cancels the stream of a request command',
        () async {
      final req = GHumanWithArgsReq((b) => b..vars.id = '1');
      var cancelled = false;
      final responses = StreamController<
              OperationResponse<GHumanWithArgsData, GHumanWithArgsVars>>(
          onCancel: () => cancelled = true);
      when(link.request(req)).thenAnswer((_) => responses.stream);

      // the cancel command directly follows the request command: the isolate
      // has not sent anything yet
      RequestCommand(sendPort, req).handle(link, receivePort);
      CancelStreamCommand(sendPort).handle(link, receivePort);

      expect(cancelled, isTrue);
      verifyNoMoreInteractions(sendPort);

      // a second cancel, or one for a stream that is already done, is ignored
      CancelStreamCommand(sendPort).handle(link, receivePort);
    });

    test('can handle remove optimistic patch command', () {
      RemoveOptimisticPatch(
              sendPort, GHumanWithArgsReq((b) => b..vars.id = '1'))
          .handle(link, receivePort);

      verifyInOrder([
        link.cache,
        cache.removeOptimisticPatch(GHumanWithArgsReq((b) => b..vars.id = '1')),
        sendPort.send(null)
      ]);
      verifyNoMoreInteractions(cache);
      verifyNoMoreInteractions(link);
      verifyNoMoreInteractions(sendPort);
      verifyNoMoreInteractions(receivePort);
    });

    test('can handle ClearOptimisticPatchesCommand command', () {
      ClearOptimisticPatchesCommand(sendPort).handle(link, receivePort);

      verifyInOrder(
          [link.cache, cache.clearOptimisticPatches(), sendPort.send(null)]);
      verifyNoMoreInteractions(cache);
      verifyNoMoreInteractions(link);
      verifyNoMoreInteractions(sendPort);
      verifyNoMoreInteractions(receivePort);
    });

    test('can handle watchQuery command', () {
      final req = GHumanWithArgsReq((b) => b..vars.id = '1');
      WatchQueryCommand(sendPort, req).handle(link, receivePort);

      verifyInOrder([
        link.cache,
        cache.watchQuery(req),
      ]);
    });

    test('watchQuery command passes on optimistic', () {
      final req = GHumanWithArgsReq((b) => b..vars.id = '1');
      WatchQueryCommand(sendPort, req, optimistic: false)
          .handle(link, receivePort);

      verify(cache.watchQuery(req, optimistic: false));
    });

    test('can handle watchFragment command', () {
      final fragment = GReviewFragmentReq((b) => b..idFields = {'id': '2'});
      WatchFragmentCommand(sendPort, fragment).handle(link, receivePort);

      verifyInOrder([
        link.cache,
        cache.watchFragment(fragment),
      ]);
    });

    test('watchFragment command passes on optimistic', () {
      final fragment = GReviewFragmentReq((b) => b..idFields = {'id': '2'});
      WatchFragmentCommand(sendPort, fragment, optimistic: false)
          .handle(link, receivePort);

      verify(cache.watchFragment(fragment, optimistic: false));
    });
  });
}

class _AsyncFailingCommand implements IsolateCommand {
  _AsyncFailingCommand(this.sendPort);

  @override
  SendPort sendPort;

  @override
  Future<void> handle(TypedLinkWithCacheAndRequestController link,
      ReceivePort receivePort) async {
    await null;
    throw StateError('async failed');
  }
}

TypeMatcher<RequestResponse> _response(RequestResponseType type) =>
    isA<RequestResponse>().having((p) => p.type, 'type', type);
