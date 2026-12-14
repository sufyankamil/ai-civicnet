import 'dart:async';

import 'package:get/get.dart';

import '../../domain/usecases/chat_usecases.dart';
import 'ordered_send_queue.dart';
import '../../domain/entities/chat_conversation_entity.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/usecases/delete_message_usecase.dart';
import '../../domain/usecases/delete_conversation_usecase.dart';
import '../../../../services/logger_service.dart';
import '../../../../core/usecases/usecase.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

class ChatViewModel extends GetxController {
  final GetConversationsUseCase getConversationsUseCase;
  final SendMessageUseCase sendMessageUseCase;
  final MarkConversationAsReadUseCase markConversationAsReadUseCase;
  final MarkAllConversationsAsReadUseCase markAllConversationsAsReadUseCase;
  final DeleteMessageUseCase deleteMessageUseCase;
  final DeleteConversationUseCase deleteConversationUseCase;

  ChatViewModel({
    required this.getConversationsUseCase,
    required this.sendMessageUseCase,
    required this.markConversationAsReadUseCase,
    required this.markAllConversationsAsReadUseCase,
    required this.deleteMessageUseCase,
    required this.deleteConversationUseCase,
  });

  final RxList<ChatConversationEntity> _conversations =
      <ChatConversationEntity>[].obs;
  final RxBool _isLoading = false.obs;
  final RxBool _isSending = false.obs;
  final OrderedSendQueue _sendQueue = OrderedSendQueue();
  RealtimeChannel? _messageSubscription;
  StreamSubscription? _authSubscription;
  final RxList<MessageEntity> _messages = <MessageEntity>[].obs;
  final RxList<MessageEntity> _pendingMessages = <MessageEntity>[].obs;
  final Rx<MessageEntity?> _replyingTo = Rx<MessageEntity?>(null);
  String? _currentUserId;

  List<ChatConversationEntity> get conversations => _conversations;
  List<MessageEntity> get messages => _messages;
  List<MessageEntity> get pendingMessages => _pendingMessages;
  MessageEntity? get replyingTo => _replyingTo.value;
  bool get isLoading => _isLoading.value;
  bool get isSending => _isSending.value;

  final RxInt _totalUnreadCount = 0.obs;
  int get totalUnreadCount => _totalUnreadCount.value;

  void _updateUnreadCount() {
    _totalUnreadCount.value = _conversations.fold(
      0,
      (sum, conv) => sum + conv.unreadCount,
    );
  }

  @override
  void onInit() {
    super.onInit();
    _sendQueue.addListener(() => _isSending.value = _sendQueue.inFlight > 0);

    _currentUserId = Supabase.instance.client.auth.currentUser?.id;

    _authSubscription = Supabase.instance.client.auth.onAuthStateChange.listen((
      data,
    ) {
      final session = data.session;
      final newUserId = session?.user.id;

      if (newUserId != _currentUserId) {
        _currentUserId = newUserId;
        if (newUserId == null) {
          // Logged out
          _conversations.clear();
          _pendingMessages.clear();
          _updateUnreadCount();
          _messageSubscription?.unsubscribe();
          _messageSubscription = null;
        } else {
          // New user logged in
          _conversations.clear();
          _pendingMessages.clear();
          _updateUnreadCount();
          fetchConversations();
          _setupRealtime();
        }
      }
    });

    if (_currentUserId != null) {
      fetchConversations();
      _setupRealtime();
    }
  }

  void _setupRealtime() {
    final currentUserId = Supabase.instance.client.auth.currentUser?.id;
    if (currentUserId == null) return;

    _messageSubscription?.unsubscribe();

    _messageSubscription = Supabase.instance.client
        .channel('public:messages:badge_update_$currentUserId')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'messages',
          callback: (payload) {
            final newRecord = payload.newRecord;
            if (newRecord['sender_id'] != currentUserId) {
              fetchConversations();
            }
          },
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'messages',
          callback: (_) {
            fetchConversations();
          },
        )
        .subscribe();
  }

  @override
  void onClose() {
    _authSubscription?.cancel();
    _messageSubscription?.unsubscribe();
    _sendQueue.dispose();
    super.onClose();
  }

  void setReplyingTo(MessageEntity? message) {
    _replyingTo.value = message;
  }

  Future<void> fetchConversations() async {
    _isLoading.value = true;
    final result = await getConversationsUseCase(const NoParams());

    result.fold(
      (failure) {
        logger.e('Failed to fetch conversations: ${failure.message}');
      },
      (convos) {
        _conversations.assignAll(convos);
        _updateUnreadCount();
      },
    );
    _isLoading.value = false;
  }

  Stream<List<MessageEntity>> getMessagesStream(String conversationId) {
    // For streams, usecases are a bit verbose without stream support, so we pass through repository
    return getConversationsUseCase.repository.getMessagesStream(conversationId);
  }

  /// Merge server messages with optimistic pending sends for instant UI.
  List<MessageEntity> messagesWithPending(
    String conversationId,
    List<MessageEntity> serverMessages,
  ) {
    final pending = _pendingMessages.where((pending) {
      if (pending.conversationId != conversationId) return false;
      final confirmed = serverMessages.any(
        (server) =>
            server.senderId == pending.senderId &&
            server.content == pending.content &&
            !server.isPending &&
            server.createdAt.difference(pending.createdAt).abs().inMinutes < 5,
      );
      return !confirmed;
    }).toList();
    if (pending.isEmpty) return serverMessages;
    return [...serverMessages, ...pending];
  }

  /// Drop pending bubbles once the realtime stream confirms them.
  void pruneConfirmedPending(
    String conversationId,
    List<MessageEntity> serverMessages,
  ) {
    _reconcilePending(conversationId, serverMessages);
  }

  void _reconcilePending(
    String conversationId,
    List<MessageEntity> serverMessages,
  ) {
    if (_pendingMessages.isEmpty) return;
    _pendingMessages.removeWhere((pending) {
      if (pending.conversationId != conversationId) return false;
      return serverMessages.any(
        (server) =>
            server.senderId == pending.senderId &&
            server.content == pending.content &&
            !server.isPending &&
            server.createdAt.difference(pending.createdAt).abs().inMinutes < 5,
      );
    });
  }

  Future<bool> sendMessage(
    String conversationId,
    String content, {
    String type = 'text',
  }) async {
    if (content.isEmpty) return false;

    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) return false;

    // Capture reply ID and clear it immediately for UI responsiveness
    final replyToId = _replyingTo.value?.id;
    _replyingTo.value = null;

    final tempId = 'pending_${DateTime.now().microsecondsSinceEpoch}';
    final pending = MessageEntity(
      id: tempId,
      conversationId: conversationId,
      senderId: userId,
      content: content,
      type: type,
      createdAt: DateTime.now(),
      isRead: true,
      replyToId: replyToId,
      isPending: true,
    );
    _pendingMessages.add(pending);

    final params = SendMessageParams(
      conversationId: conversationId,
      content: content,
      type: type,
      replyToId: replyToId,
    );
    // Queued, not rejected: a second message sent while one is in flight
    // goes out after it, in order.
    final sent = await _sendQueue.add(() async {
      final result = await sendMessageUseCase(params);
      return result.fold((failure) {
        logger.e('Failed to send message: ${failure.message}');
        return false;
      }, (_) => true);
    });
    if (!sent) _pendingMessages.removeWhere((m) => m.id == tempId);
    return sent;
  }

  Future<bool> deleteMessage(String messageId) async {
    final params = DeleteMessageParams(messageId: messageId);
    final result = await deleteMessageUseCase(params);

    final failed = result.fold((failure) {
      logger.e('Failed to delete message: ${failure.message}');
      return true;
    }, (_) => false);
    if (failed) return false;

    // Keep inbox preview in sync (don't wait for pop-to-list refresh).
    await fetchConversations();
    return true;
  }

  Future<bool> deleteConversation(String conversationId) async {
    final params = DeleteConversationParams(conversationId: conversationId);
    final result = await deleteConversationUseCase(params);

    return result.fold(
      (failure) {
        logger.e('Failed to delete conversation: ${failure.message}');
        return false;
      },
      (_) {
        // Optimistically remove from local list
        _conversations.removeWhere((c) => c.id == conversationId);
        _updateUnreadCount();
        return true;
      },
    );
  }

  Future<bool> markConversationAsRead(String conversationId) async {
    final params = MarkConversationAsReadParams(conversationId: conversationId);
    final result = await markConversationAsReadUseCase(params);

    return result.fold(
      (failure) {
        logger.e('Failed to mark conversation as read: ${failure.message}');
        return false;
      },
      (_) {
        // Optimistically update the UI by resetting the unread count for this conversation
        final index = _conversations.indexWhere((c) => c.id == conversationId);
        if (index != -1) {
          final updatedConv = _conversations[index].copyWith(unreadCount: 0);
          _conversations[index] = updatedConv;
          _updateUnreadCount();
        }
        return true;
      },
    );
  }

  Future<bool> markAllMessagesAsRead() async {
    _isLoading.value = true;
    final result = await markAllConversationsAsReadUseCase(const NoParams());
    _isLoading.value = false;

    return result.fold(
      (failure) {
        logger.e('Failed to mark all as read: ${failure.message}');
        return false;
      },
      (_) {
        // Update all local conversations unreadCount to 0
        for (int i = 0; i < _conversations.length; i++) {
          if (_conversations[i].unreadCount > 0) {
            _conversations[i] = _conversations[i].copyWith(unreadCount: 0);
          }
        }
        _updateUnreadCount();
        return true;
      },
    );
  }

  Future<bool> isUserBlocked(String userId) async {
    final result = await getConversationsUseCase.repository.isUserBlocked(
      userId,
    );
    return result.fold((l) => false, (r) => r);
  }

  Future<List<String>> getBlockedUserIds() async {
    final result = await getConversationsUseCase.repository.getBlockedUserIds();
    return result.fold((l) => [], (r) => r);
  }

  Future<bool> blockUser(String userId) async {
    final result = await getConversationsUseCase.repository.blockUser(userId);
    return result.fold((l) => false, (r) => true);
  }

  Future<bool> unblockUser(String userId) async {
    final result = await getConversationsUseCase.repository.unblockUser(userId);
    return result.fold((l) => false, (r) => true);
  }

  Future<bool> reportUser(String userId, String reason) async {
    final result = await getConversationsUseCase.repository.reportUser(
      userId,
      reason,
    );
    return result.fold((l) => false, (r) => true);
  }
}
