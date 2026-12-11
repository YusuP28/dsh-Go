import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'hosts_state.dart';

<<<<<<< HEAD
/// Open a conversation at the newest line, or at a switched version's prompt.
class ChatReveal {
  const ChatReveal(this.sessionId, this.serial, {this.host, this.promptSeq, this.afterReply = false});
=======
/// Open a conversation at the newest line, or at a switched version's prompt,
/// or at a turn picked from its trajectory.
class ChatReveal {
  const ChatReveal(
    this.sessionId,
    this.serial, {
    this.host,
    this.promptSeq,
    this.afterReply = false,
    this.toTurn = false,
  });
>>>>>>> upstream/main

  final String sessionId;
  final HostRef? host;
  final int? promptSeq;
  final bool afterReply;

<<<<<<< HEAD
=======
  /// The prompt goes to the top of the list, for reading its turn from there
  /// (a version's prompt sits at the bottom instead, by the composer). Whatever
  /// covers the chat (对话详情 as a page or a sheet, the side panel) gets out
  /// of the way.
  final bool toTurn;

>>>>>>> upstream/main
  /// Counts requests, so the same conversation asked twice is two changes.
  final int serial;
}

/// The app came back to a conversation to show a result (a finished phone
/// task, state/phone_turn_end.dart): its chat jumps to the bottom, wherever it
/// was scrolled. A chat opened fresh starts there anyway.
class ChatRevealController extends Notifier<ChatReveal?> {
  @override
  ChatReveal? build() => null;

<<<<<<< HEAD
  void reveal(String sessionId, {int? promptSeq, bool afterReply = false}) => state = ChatReveal(
=======
  void reveal(String sessionId, {int? promptSeq, bool afterReply = false, bool toTurn = false}) => state = ChatReveal(
>>>>>>> upstream/main
    sessionId,
    (state?.serial ?? 0) + 1,
    host: promptSeq == null ? null : ref.read(activeHostProvider),
    promptSeq: promptSeq,
    afterReply: afterReply,
<<<<<<< HEAD
=======
    toTurn: toTurn,
>>>>>>> upstream/main
  );

  void consumeVersion(ChatReveal reveal) {
    if (identical(state, reveal)) state = null;
  }
}

final chatRevealProvider = NotifierProvider<ChatRevealController, ChatReveal?>(ChatRevealController.new);
