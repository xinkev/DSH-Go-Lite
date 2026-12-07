import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 编辑的是哪一条:哪一版对话里的哪个提问。
typedef PendingEdit = ({String sessionId, int promptSeq});

/// 正在改写的那条消息。切点等到发送时才发生,所以在发出之前,对话里它之后
/// 的内容都还在——用户还能改主意、还能往回看。
class PendingEditController extends Notifier<PendingEdit?> {
  @override
  PendingEdit? build() => null;

  void start(String sessionId, int promptSeq) => state = (sessionId: sessionId, promptSeq: promptSeq);

  /// [sessionId] 上等着的编辑,取走即清掉。
  PendingEdit? take(String sessionId) {
    final edit = state;
    if (edit == null || edit.sessionId != sessionId) return null;
    state = null;
    return edit;
  }

  void clear() => state = null;
}

final pendingEditProvider = NotifierProvider<PendingEditController, PendingEdit?>(PendingEditController.new);
