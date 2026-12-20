import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:lantern/src/controller.dart';
import 'package:lantern/src/protocol.dart';

import 'fakes.dart';

class _HeldTransport extends FakeTransport {
  final pending = <Completer<void>>[];

  @override
  Future<void> call(String method, [Map<String, dynamic>? args]) {
    if (method == 'send' &&
        Packet.decode(args!['data'] as String)?.kind == 'guardianRequest') {
      calls.add((method, args));
      final completion = Completer<void>();
      pending.add(completion);
      return completion.future;
    }
    return super.call(method, args);
  }
}

class _Session {
  final transport = _HeldTransport();
  final location = FakeLocation();
  late final controller = LanternController(transport, location, FakeProfile());
  bool disposed = false;

  Future<void> open() async {
    await controller.initialize();
    await controller.start();
    transport.emit('invitation');
    await controller.respond(true);
    transport.emit('connected');
  }

  void respond(bool accept) {
    final response = Packet('guardianResponse', newId(), {'accepted': accept});
    transport.emit('data', data: response.encode());
  }

  void dispose() {
    controller.dispose();
    disposed = true;
  }

  Future<void> close() async {
    if (!disposed) {
      dispose();
    }
    for (final completion in transport.pending) {
      if (!completion.isCompleted) {
        completion.complete();
      }
    }
    await transport.stream.close();
    await location.stream.close();
  }
}

void _guardianTest(
  String name,
  Future<void> Function(WidgetTester tester, _Session session) body,
) {
  testWidgets(name, (tester) async {
    final session = _Session();
    try {
      await session.open();
      await body(tester, session);
    } finally {
      await session.close();
    }
  });
}

void main() {
  _guardianTest('expired request keeps expiry after late failure', (
    tester,
    s,
  ) async {
    final request = s.controller.requestGuardian();
    await tester.pump(const Duration(seconds: 35));
    final status = s.controller.guardianStatus;
    expect(status, contains('expired'));

    s.transport.pending.single.completeError(StateError('old failure'));
    await request;
    expect(s.controller.guardianStatus, status);
    expect(s.controller.error, isEmpty);
    s.respond(true);
    expect(s.controller.guardianAccepted, isFalse);
  });

  _guardianTest('old failure cannot cancel a later request deadline', (
    tester,
    s,
  ) async {
    final first = s.controller.requestGuardian();
    await tester.pump(const Duration(seconds: 35));
    final second = s.controller.requestGuardian();
    expect(s.transport.pending, hasLength(2));
    s.transport.pending.first.completeError(StateError('old failure'));
    await first;
    expect(s.controller.guardianStatus, contains('Waiting'));
    expect(s.controller.error, isEmpty);

    // The second request still blocks a third and retains its own deadline.
    await s.controller.requestGuardian();
    expect(s.transport.pending, hasLength(2));
    await tester.pump(const Duration(seconds: 34));
    expect(s.controller.guardianStatus, contains('Waiting'));
    await tester.pump(const Duration(seconds: 1));
    expect(s.controller.guardianStatus, contains('expired'));
    s.transport.pending.last.complete();
    await second;
    s.respond(true);
    expect(s.controller.guardianAccepted, isFalse);
  });

  for (final accept in [true, false]) {
    _guardianTest('peer response survives late request failure: $accept', (
      tester,
      s,
    ) async {
      final request = s.controller.requestGuardian();
      s.respond(accept);
      final status = s.controller.guardianStatus;
      expect(s.controller.guardianAccepted, accept);

      s.transport.pending.single.completeError(StateError('late failure'));
      await request;
      expect(s.controller.guardianStatus, status);
      expect(s.controller.error, isEmpty);
      expect(s.controller.guardianAccepted, accept);
      await tester.pump(const Duration(seconds: 35));
      expect(s.controller.guardianStatus, status);
    });
  }

  _guardianTest('current request failure remains visible and permits retry', (
    tester,
    s,
  ) async {
    final first = s.controller.requestGuardian();
    s.transport.pending.single.completeError(StateError('current failure'));
    await first;
    expect(s.controller.guardianStatus, 'Request failed.');
    expect(s.controller.error, 'current failure');

    s.controller.clearError();
    final second = s.controller.requestGuardian();
    expect(s.transport.pending, hasLength(2));
    s.transport.pending.last.complete();
    await second;
    s.respond(true);
    expect(s.controller.guardianAccepted, isTrue);
    expect(s.controller.guardianStatus, contains('Guardian accepted'));
    expect(s.controller.error, isEmpty);
    await tester.pump(const Duration(seconds: 35));
    expect(s.controller.guardianStatus, contains('Guardian accepted'));
  });

  _guardianTest('successful submission still needs response before expiry', (
    tester,
    s,
  ) async {
    final request = s.controller.requestGuardian();
    s.transport.pending.single.complete();
    await request;
    expect(s.controller.guardianAccepted, isFalse);
    expect(s.controller.guardianStatus, contains('Waiting'));
    await s.controller.requestGuardian();
    expect(s.transport.pending, hasLength(1));
    await tester.pump(const Duration(seconds: 35));
    expect(s.controller.guardianStatus, contains('expired'));
    s.respond(true);
    expect(s.controller.guardianAccepted, isFalse);
  });

  for (final interruption in ['background', 'dispose']) {
    _guardianTest('request failure stays inert after $interruption', (
      tester,
      s,
    ) async {
      final request = s.controller.requestGuardian();
      if (interruption == 'background') {
        s.controller.setForeground(false);
      } else {
        s.dispose();
      }
      final status = s.controller.guardianStatus;
      s.transport.pending.single.completeError(StateError('late failure'));
      await request;
      expect(s.controller.guardianStatus, status);
      expect(s.controller.error, isEmpty);
      expect(s.controller.guardianAccepted, isFalse);
      await tester.pump(const Duration(seconds: 35));
      expect(s.controller.guardianStatus, status);
    });
  }
}
