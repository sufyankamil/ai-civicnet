import 'package:flutter/foundation.dart';

/// Runs message sends one at a time, in the order they were added.
///
/// Sends used to be rejected while another was in flight, and the composer
/// had already been cleared, so a quick second message was lost. Queuing keeps
/// every message and its order. A failed or throwing send resolves to `false`
/// and does not block the ones after it.
class OrderedSendQueue extends ChangeNotifier {
  Future<void> _tail = Future.value();
  int _inFlight = 0;

  /// Sends added and not yet finished (including the one running).
  int get inFlight => _inFlight;

  Future<bool> add(Future<bool> Function() send) {
    _inFlight++;
    notifyListeners();

    final result = _tail.then((_) async {
      try {
        return await send();
      } catch (_) {
        return false;
      } finally {
        _inFlight--;
        notifyListeners();
      }
    });
    _tail = result;
    return result;
  }
}
