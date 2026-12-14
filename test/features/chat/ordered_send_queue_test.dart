import 'dart:async';

import 'package:civic_net/features/chat/presentation/viewmodels/ordered_send_queue.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late OrderedSendQueue queue;

  setUp(() => queue = OrderedSendQueue());

  test('accepts a second send while the first is in flight', () async {
    final first = Completer<bool>();
    final a = queue.add(() => first.future);
    final b = queue.add(() async => true);

    expect(queue.inFlight, 2);
    first.complete(true);
    expect(await a, isTrue);
    expect(await b, isTrue);
    expect(queue.inFlight, 0);
  });

  test('runs sends one at a time, in the order they were added', () async {
    final log = <String>[];
    final gate = Completer<void>();

    final a = queue.add(() async {
      log.add('a start');
      await gate.future;
      log.add('a end');
      return true;
    });
    final b = queue.add(() async {
      log.add('b start');
      return true;
    });

    await pumpEventQueue();
    expect(log, ['a start']);
    gate.complete();
    await Future.wait([a, b]);
    expect(log, ['a start', 'a end', 'b start']);
  });

  test('a failed send does not block the next one', () async {
    final a = queue.add(() async => false);
    final b = queue.add(() async => throw Exception('network'));
    final c = queue.add(() async => true);

    expect(await a, isFalse);
    expect(await b, isFalse);
    expect(await c, isTrue);
    expect(queue.inFlight, 0);
  });

  test('notifies listeners when the in-flight count changes', () async {
    final counts = <int>[];
    queue.addListener(() => counts.add(queue.inFlight));

    await queue.add(() async => true);
    expect(counts, [1, 0]);
  });
}
