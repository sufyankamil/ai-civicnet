import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../domain/entities/message_entity.dart';

/// What the chat screen shows for one conversation.
@immutable
class ConversationFeedState {
  const ConversationFeedState({
    this.messages = const [],
    this.isLoading = true,
    this.hasError = false,
  });

  final List<MessageEntity> messages;

  /// True until the first list arrives.
  final bool isLoading;

  /// The live stream failed; [messages] still holds the last good list.
  final bool hasError;
}

/// Opens a conversation's message stream once and keeps the latest list.
///
/// The chat screen used to call `getMessagesStream` inside `build`, so every
/// rebuild opened a new realtime stream and `StreamBuilder` dropped back to an
/// empty list until it loaded, which made old messages vanish and reappear.
/// Create one per open screen in `initState` and [dispose] it with the screen.
class ConversationMessageFeed extends ValueNotifier<ConversationFeedState> {
  ConversationMessageFeed(Stream<List<MessageEntity>> Function() open)
    : super(const ConversationFeedState()) {
    _subscription = open().listen(
      (messages) =>
          value = ConversationFeedState(messages: messages, isLoading: false),
      onError: (Object _) => value = ConversationFeedState(
        messages: value.messages,
        isLoading: false,
        hasError: true,
      ),
    );
  }

  late final StreamSubscription<List<MessageEntity>> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
