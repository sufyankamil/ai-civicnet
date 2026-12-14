import 'dart:async';

import 'package:civic_net/features/chat/domain/entities/message_entity.dart';
import 'package:civic_net/features/chat/presentation/viewmodels/conversation_message_feed.dart';
import 'package:flutter_test/flutter_test.dart';

MessageEntity _msg(String id) => MessageEntity(
  id: id,
  conversationId: 'c1',
  senderId: 'u1',
  content: 'hello $id',
  type: 'text',
  createdAt: DateTime(2026, 12, 14, 10),
  isRead: true,
);

void main() {
  late StreamController<List<MessageEntity>> source;
  late int opened;
  late ConversationMessageFeed feed;

  setUp(() {
    source = StreamController<List<MessageEntity>>();
    opened = 0;
    feed = ConversationMessageFeed(() {
      opened++;
      return source.stream;
    });
  });

  tearDown(() async {
    feed.dispose();
    await source.close();
  });

  test('is loading with no messages before the first event', () {
    expect(feed.value.isLoading, isTrue);
    expect(feed.value.messages, isEmpty);
  });

  test('opens the source stream once, however often it is read', () async {
    feed.value;
    feed.value;
    source.add([_msg('1')]);
    await pumpEventQueue();
    feed.value;
    expect(opened, 1);
  });

  test('keeps the latest server list and stops loading', () async {
    source.add([_msg('1')]);
    await pumpEventQueue();
    source.add([_msg('1'), _msg('2')]);
    await pumpEventQueue();

    expect(feed.value.isLoading, isFalse);
    expect(feed.value.messages.map((m) => m.id), ['1', '2']);
  });

  test('keeps the last messages when the stream errors', () async {
    source.add([_msg('1')]);
    await pumpEventQueue();
    source.addError(Exception('realtime dropped'));
    await pumpEventQueue();

    expect(feed.value.messages.map((m) => m.id), ['1']);
    expect(feed.value.hasError, isTrue);
  });

  test('a later event clears the error', () async {
    source.addError(Exception('realtime dropped'));
    await pumpEventQueue();
    source.add([_msg('1')]);
    await pumpEventQueue();

    expect(feed.value.hasError, isFalse);
    expect(feed.value.isLoading, isFalse);
  });

  test('notifies listeners on each new list', () async {
    var calls = 0;
    feed.addListener(() => calls++);
    source.add([_msg('1')]);
    await pumpEventQueue();
    source.add([_msg('1'), _msg('2')]);
    await pumpEventQueue();
    expect(calls, 2);
  });

  test('stops listening to the source after dispose', () async {
    final s = StreamController<List<MessageEntity>>();
    final f = ConversationMessageFeed(() => s.stream);
    expect(s.hasListener, isTrue);
    f.dispose();
    expect(s.hasListener, isFalse);
    await s.close();
  });
}
