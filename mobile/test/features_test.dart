import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:lantern/src/controller.dart';
import 'package:lantern/src/protocol.dart';
import 'package:lantern/src/navigation.dart';
import 'package:lantern/src/services.dart';
import 'fakes.dart';

class _CountingLocation extends FakeLocation {
  int authorizations = 0;

  @override
  Future<void> authorize() {
    authorizations++;
    return super.authorize();
  }
}

// Captures registrations to replay stale terminal callbacks synthetically.
// A normal Dart subscription suppresses further events after cancellation.
class _RetainedTerminalStream extends Stream<Fix> {
  final source = StreamController<Fix>.broadcast(sync: true);
  final errors = <void Function(Object)>[];
  final completions = <void Function()>[];

  @override
  StreamSubscription<Fix> listen(
    void Function(Fix)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    errors.add((error) {
      if (onError != null) {
        Function.apply(onError, [error]);
      }
    });
    completions.add(() => onDone?.call());
    return source.stream.listen(
      onData,
      onError: onError,
      onDone: onDone,
      cancelOnError: cancelOnError,
    );
  }
}

class _TerminalLocation extends LocationSource {
  @override
  final _RetainedTerminalStream fixes = _RetainedTerminalStream();
  int authorizations = 0;

  @override
  Future<void> authorize() async {
    authorizations++;
  }
}

void main() {
  late FakeTransport transport;
  late FakeLocation location;
  late LanternController c;
  setUp(() async {
    transport = FakeTransport();
    location = FakeLocation();
    c = LanternController(transport, location, FakeProfile());
    await c.initialize();
    await c.start();
    transport.emit('invitation');
    await c.respond(true);
    transport.emit('connected');
  });
  tearDown(() async {
    c.dispose();
    await transport.stream.close();
    await location.stream.close();
  });
  void receive(String kind, Map<String, dynamic> body) =>
      transport.emit('data', data: Packet(kind, newId(), body).encode());

  test('disappearing message expiry travels with message', () async {
    c.setMessageLifetime(60);
    await c.send('Temporary');
    final packet = Packet.decode(transport.calls.last.$2!['data'] as String)!;
    expect(packet.body['ttl'], 60);
    expect(c.notes.single.expiresAt, isNotNull);
    receive('text', {'text': 'Also temporary', 'ttl': 300});
    expect(c.notes.last.expiresAt, isNotNull);
    expect(
      Packet.decode(
        Packet('text', newId(), {'text': 'bad', 'ttl': -1}).encode(),
      ),
      isNull,
    );
    c.setMessageLifetime(2);
    expect(c.messageLifetimeSeconds, 60);
  });
  test(
    'guardian permission is separate and unsolicited acceptance ignored',
    () async {
      receive('guardianResponse', {'accepted': true});
      expect(c.guardianAccepted, isFalse);
      await c.sendSos();
      expect(transport.calls.where((call) => call.$1 == 'send'), isEmpty);
      await c.requestGuardian();
      receive('guardianResponse', {'accepted': true});
      expect(c.guardianAccepted, isTrue);
      c.armCheckIn(const Duration(minutes: 5));
      expect(c.checkInUntil, isNotNull);
      await c.sendSos();
      expect(c.guardianStatus, contains('receipt not confirmed'));
      expect(c.sharing, isFalse);
      c.setForeground(false);
      expect(c.checkInUntil, isNull);
      expect(c.guardianAccepted, isFalse);
    },
  );
  test('alerts ignored unless local peer agreed to guardian role', () async {
    receive('guardianAlert', {});
    expect(c.incomingAlert, isEmpty);
    receive('guardianRequest', {});
    expect(c.guardianRequested, isTrue);
    await c.respondGuardian(true);
    receive('guardianAlert', {});
    expect(c.incomingAlert, contains('assistance'));
  });
  test(
    'local navigation never sends position and rejects malformed fixes',
    () async {
      await c.startNavigation();
      location.stream.add(const Fix(0, 0, 5));
      location.stream.add(const Fix(91, 0, 5));
      expect(c.breadcrumbs.length, 1);
      c.saveWaypoint('Start');
      expect(c.waypoints.length, 1);
      location.stream.add(const Fix(0, 0.001, 5));
      expect(
        c.navigationTo(c.waypoints['Start']!)!.distanceMeters,
        closeTo(111.2, 1),
      );
      expect(transport.calls.where((call) => call.$1 == 'send'), isEmpty);
      c.setForeground(false);
      expect(c.navigating, isFalse);
      expect(c.localFix, isNull);
      c.clearTrail();
      expect(c.waypoints, isEmpty);
      expect(c.breadcrumbs, isEmpty);
    },
  );
  test('late GPS permission cannot restart a background session', () async {
    location.permission = Completer<void>();
    final operation = c.startNavigation();
    c.setForeground(false);
    location.permission!.complete();
    await operation;
    expect(c.navigating, isFalse);
  });
  for (final interruption in ['stop', 'restart', 'background']) {
    test(
      'late navigation permission failure is ignored after $interruption',
      () async {
        final permission = Completer<void>();
        location.permission = permission;
        final operation = c.startNavigation();
        if (interruption == 'background') {
          c.setForeground(false);
        } else {
          await c.stopNavigation();
        }
        if (interruption == 'restart') {
          location.permission = null;
          await c.startNavigation();
          location.stream.add(const Fix(38.6, -9.1, 10));
          expect(c.navigating, isTrue);
          expect(c.localFix, isNotNull);
        }
        await Future<void>.delayed(Duration.zero);
        final fix = c.localFix;
        c.error = 'Current session notice';
        var notifications = 0;
        c.addListener(() => notifications++);
        permission.completeError(StateError('Old permission denied'));
        await operation;
        expect(c.error, 'Current session notice');
        expect(notifications, 0);
        expect(c.navigating, interruption == 'restart');
        expect(location.stream.hasListener, interruption == 'restart');
        expect(c.localFix, same(fix));
        if (interruption == 'restart') {
          location.stream.add(const Fix(38.7, -9.2, 10));
          expect(c.localFix?.latitude, 38.7);
        }
      },
    );
  }

  test('current navigation permission denial remains visible', () async {
    final permission = Completer<void>();
    location.permission = permission;
    final operation = c.startNavigation();
    permission.completeError(StateError('GPS permission denied'));
    await operation;
    expect(c.error, contains('GPS permission denied'));
    expect(c.navigating, isFalse);
    expect(location.stream.hasListener, isFalse);
  });

  test(
    'disposed navigation cannot authorise GPS or report old failure',
    () async {
      final t = FakeTransport();
      final source = _CountingLocation();
      final controller = LanternController(t, source, FakeProfile());
      var disposed = false;
      try {
        final permission = Completer<void>();
        source.permission = permission;
        final operation = controller.startNavigation();
        expect(source.authorizations, 1);
        controller.dispose();
        disposed = true;
        permission.completeError(StateError('Disposed permission denied'));
        await operation;
        expect(controller.error, isEmpty);
        expect(source.stream.hasListener, isFalse);
        source.permission = null;
        await controller.startNavigation();
        expect(source.authorizations, 1);
        expect(controller.navigating, isFalse);
        expect(source.stream.hasListener, isFalse);
      } finally {
        if (!disposed) {
          controller.dispose();
        }
        await t.stream.close();
        await source.stream.close();
      }
    },
  );

  for (final terminal in ['error', 'done']) {
    for (final interruption in ['stop', 'restart', 'background', 'dispose']) {
      test(
        'stale navigation $terminal callback is ignored after $interruption',
        () async {
          final t = FakeTransport();
          final source = _TerminalLocation();
          final controller = LanternController(t, source, FakeProfile());
          var disposed = false;
          try {
            await controller.startNavigation();
            source.fixes.source.add(const Fix(38.6, -9.1, 10));
            if (interruption == 'dispose') {
              controller.dispose();
              disposed = true;
            } else if (interruption == 'background') {
              controller.setForeground(false);
            } else {
              await controller.stopNavigation();
            }
            expect(source.fixes.source.hasListener, isFalse);
            if (interruption == 'restart') {
              await controller.startNavigation();
              source.fixes.source.add(const Fix(38.7, -9.2, 10));
            }
            await Future<void>.delayed(Duration.zero);
            final fix = controller.localFix;
            final fixAt = controller.localFixAt;
            final navigating = controller.navigating;
            final authorizations = source.authorizations;
            controller.error = 'Current session notice';
            var notifications = 0;
            if (!disposed) {
              controller.addListener(() => notifications++);
            }
            if (terminal == 'error') {
              source.fixes.errors.first(StateError('Old GPS stream failed'));
            } else {
              source.fixes.completions.first();
            }
            await Future<void>.delayed(Duration.zero);
            expect(controller.error, 'Current session notice');
            expect(notifications, 0);
            expect(controller.navigating, navigating);
            expect(controller.localFix, same(fix));
            expect(controller.localFixAt, fixAt);
            expect(source.authorizations, authorizations);
            expect(source.fixes.source.hasListener, interruption == 'restart');
            if (interruption == 'restart') {
              source.fixes.source.add(const Fix(38.8, -9.3, 10));
              expect(controller.localFix?.latitude, 38.8);
            }
          } finally {
            if (!disposed) {
              controller.dispose();
            }
            await t.stream.close();
            await source.fixes.source.close();
          }
        },
      );
    }

    test('current navigation $terminal stops GPS subscription', () async {
      final t = FakeTransport();
      final source = _TerminalLocation();
      final controller = LanternController(t, source, FakeProfile());
      try {
        await controller.startNavigation();
        source.fixes.source.add(const Fix(38.6, -9.1, 10));
        expect(controller.localFix, isNotNull);
        if (terminal == 'error') {
          source.fixes.source.addError(StateError('Current GPS stream failed'));
        } else {
          await source.fixes.source.close();
        }
        await Future<void>.delayed(Duration.zero);
        expect(controller.navigating, isFalse);
        expect(controller.localFix, isNull);
        expect(controller.localFixAt, isNull);
        expect(source.fixes.source.hasListener, isFalse);
        expect(source.authorizations, 1);
        expect(
          controller.error,
          terminal == 'error' ? contains('Current GPS stream failed') : isEmpty,
        );
        expect(t.calls.where((call) => call.$1 == 'send'), isEmpty);
      } finally {
        controller.dispose();
        await t.stream.close();
        await source.fixes.source.close();
      }
    });
  }

  for (final granted in [true, false]) {
    test(
      'disposed sharing ignores permission result and new start: $granted',
      () async {
        final t = FakeTransport();
        final source = _CountingLocation();
        final controller = LanternController(t, source, FakeProfile());
        var disposed = false;
        try {
          await controller.initialize();
          await controller.start();
          t.emit('invitation');
          await controller.respond(true);
          t.emit('connected');
          final permission = Completer<void>();
          source.permission = permission;
          final operation = controller.startSharing();
          expect(source.authorizations, 1);
          expect(source.stream.hasListener, isFalse);
          controller.dispose();
          disposed = true;
          controller.error = 'Existing notice';
          final calls = t.calls.length;
          if (granted) {
            permission.complete();
          } else {
            permission.completeError(StateError('Disposed permission denied'));
          }
          await operation;
          expect(controller.error, 'Existing notice');
          expect(controller.sharing, isFalse);
          expect(controller.shareUntil, isNull);
          expect(source.stream.hasListener, isFalse);
          source.permission = null;
          await controller.startSharing();
          expect(source.authorizations, 1);
          expect(controller.sharing, isFalse);
          expect(controller.shareUntil, isNull);
          expect(source.stream.hasListener, isFalse);
          source.stream.add(const Fix(38.6, -9.1, 10));
          await Future<void>.delayed(Duration.zero);
          expect(t.calls.length, calls);
          expect(controller.error, 'Existing notice');
        } finally {
          if (!disposed) {
            controller.dispose();
          }
          await t.stream.close();
          await source.stream.close();
        }
      },
    );

    test('current sharing permission result: $granted', () async {
      final permission = Completer<void>();
      location.permission = permission;
      final operation = c.startSharing();
      expect(c.sharing, isFalse);
      expect(location.stream.hasListener, isFalse);
      if (granted) {
        permission.complete();
      } else {
        permission.completeError(StateError('GPS permission denied'));
      }
      await operation;
      expect(c.sharing, granted);
      expect(location.stream.hasListener, granted);
      if (granted) {
        expect(c.error, isEmpty);
        expect(c.shareUntil, isNotNull);
        location.stream.add(const Fix(38.6, -9.1, 10));
        await Future<void>.delayed(Duration.zero);
        final packet = Packet.decode(
          transport.calls.last.$2!['data'] as String,
        )!;
        expect(packet.kind, 'location');
        await c.stopSharing();
        expect(location.stream.hasListener, isFalse);
        expect(c.shareUntil, isNull);
      } else {
        expect(c.error, contains('GPS permission denied'));
        expect(c.shareUntil, isNull);
        expect(transport.calls.where((call) => call.$1 == 'send'), isEmpty);
      }
    });
  }

  for (final terminal in ['error', 'done']) {
    for (final interruption in [
      'stop',
      'restart',
      'same-peer',
      'different-peer',
      'background',
      'dispose',
    ]) {
      test(
        'stale sharing $terminal callback is ignored after $interruption',
        () async {
          final t = FakeTransport();
          final source = _TerminalLocation();
          final controller = LanternController(t, source, FakeProfile());
          var disposed = false;
          final restarted = [
            'restart',
            'same-peer',
            'different-peer',
          ].contains(interruption);
          try {
            await controller.initialize();
            await controller.start();
            t.emit('invitation');
            await controller.respond(true);
            t.emit('connected');
            await controller.startSharing();
            source.fixes.source.add(const Fix(38.6, -9.1, 10));
            if (interruption == 'dispose') {
              controller.dispose();
              disposed = true;
            } else if (interruption == 'background') {
              controller.setForeground(false);
            } else if (interruption.endsWith('-peer')) {
              t.emit('disconnected');
            } else {
              await controller.stopSharing();
            }
            expect(source.fixes.source.hasListener, isFalse);
            if (interruption.endsWith('-peer')) {
              final peer = interruption == 'same-peer' ? 'peer' : 'new-peer';
              t.emit('invitation', id: peer);
              await controller.respond(true);
              t.emit('connected', id: peer);
            }
            if (restarted) {
              // A new connection does not restart sharing without this opt-in.
              expect(controller.sharing, isFalse);
              await controller.startSharing();
            }
            await Future<void>.delayed(Duration.zero);
            final sharing = controller.sharing;
            final shareUntil = controller.shareUntil;
            final peer = controller.connected;
            final authorizations = source.authorizations;
            final calls = t.calls.length;
            controller.error = 'Current session notice';
            var notifications = 0;
            if (!disposed) {
              controller.addListener(() => notifications++);
            }
            if (terminal == 'error') {
              source.fixes.errors.first(StateError('Old GPS stream failed'));
            } else {
              source.fixes.completions.first();
            }
            await Future<void>.delayed(Duration.zero);
            expect(controller.error, 'Current session notice');
            expect(notifications, 0);
            expect(controller.sharing, sharing);
            expect(controller.shareUntil, shareUntil);
            expect(controller.connected, same(peer));
            expect(source.authorizations, authorizations);
            expect(source.fixes.source.hasListener, restarted);
            expect(t.calls.length, calls);
            if (restarted) {
              source.fixes.source.add(const Fix(38.8, -9.3, 10));
              await Future<void>.delayed(Duration.zero);
              final sent = Packet.decode(t.calls.last.$2!['data'] as String)!;
              expect(sent.kind, 'location');
              expect(sent.body['lat'], 38.8);
              expect(t.calls.last.$2!['id'], controller.connected!.id);
            }
          } finally {
            if (!disposed) {
              controller.dispose();
            }
            await t.stream.close();
            await source.fixes.source.close();
          }
        },
      );
    }

    test('current sharing $terminal stops GPS and notifies peer', () async {
      final t = FakeTransport();
      final source = _TerminalLocation();
      final controller = LanternController(t, source, FakeProfile());
      try {
        await controller.initialize();
        await controller.start();
        t.emit('invitation');
        await controller.respond(true);
        t.emit('connected');
        await controller.startSharing();
        source.fixes.source.add(const Fix(38.6, -9.1, 10));
        expect(controller.sharing, isTrue);
        expect(controller.shareUntil, isNotNull);
        if (terminal == 'error') {
          source.fixes.source.addError(StateError('Current GPS stream failed'));
        } else {
          await source.fixes.source.close();
        }
        await Future<void>.delayed(Duration.zero);
        expect(controller.sharing, isFalse);
        expect(controller.shareUntil, isNull);
        expect(source.fixes.source.hasListener, isFalse);
        expect(source.authorizations, 1);
        expect(
          controller.error,
          terminal == 'error' ? contains('Current GPS stream failed') : isEmpty,
        );
        final sentKinds = t.calls
            .where((call) => call.$1 == 'send')
            .map((call) => Packet.decode(call.$2!['data'] as String)!.kind);
        expect(sentKinds, ['location', 'locationStop']);
      } finally {
        controller.dispose();
        await t.stream.close();
        await source.fixes.source.close();
      }
    });
  }

  for (final action in [
    'request',
    'accept',
    'decline',
    'arm',
    'alert',
    'unaccepted-alert',
  ]) {
    testWidgets('disposed guardian action is inert: $action', (tester) async {
      final t = FakeTransport();
      final l = FakeLocation();
      final controller = LanternController(t, l, FakeProfile());
      var disposed = false;
      try {
        await controller.initialize();
        await controller.start();
        t.emit('invitation');
        await controller.respond(true);
        t.emit('connected');
        if (action == 'accept' || action == 'decline') {
          final request = Packet('guardianRequest', newId(), {});
          t.emit('data', data: request.encode());
          expect(controller.guardianRequested, isTrue);
        } else if (action == 'arm' || action == 'alert') {
          await controller.requestGuardian();
          final response = Packet('guardianResponse', newId(), {});
          response.body['accepted'] = true;
          t.emit('data', data: response.encode());
          expect(controller.guardianAccepted, isTrue);
        }
        controller.dispose();
        disposed = true;
        final calls = t.calls.length;
        final status = controller.guardianStatus;
        final requested = controller.guardianRequested;
        final accepted = controller.guardianAccepted;
        controller.error = 'Existing notice';
        switch (action) {
          case 'request':
            await controller.requestGuardian();
          case 'accept':
            await controller.respondGuardian(true);
          case 'decline':
            await controller.respondGuardian(false);
          case 'arm':
            controller.armCheckIn(const Duration(minutes: 1));
          default:
            await controller.sendSos();
        }
        expect(controller.checkInUntil, isNull);
        expect(controller.guardianStatus, status);
        expect(controller.guardianRequested, requested);
        expect(controller.guardianAccepted, accepted);
        expect(controller.error, 'Existing notice');
        expect(t.calls.length, calls);
        // Neither the 35-second request timer nor a check-in may be created.
        await tester.pump(const Duration(seconds: 61));
        expect(controller.checkInUntil, isNull);
        expect(controller.guardianStatus, status);
        expect(t.calls.length, calls);
        expect(l.stream.hasListener, isFalse);
      } finally {
        if (!disposed) {
          controller.dispose();
        }
        await t.stream.close();
        await l.stream.close();
      }
    });
  }

  for (final accept in [true, false]) {
    test('current guardian response still submits consent: $accept', () async {
      receive('guardianRequest', {});
      await c.respondGuardian(accept);
      expect(c.guardianRequested, isFalse);
      final data = transport.calls.last.$2!['data'] as String;
      final packet = Packet.decode(data)!;
      expect(packet.kind, 'guardianResponse');
      expect(packet.body['accepted'], accept);
      receive('guardianAlert', {});
      expect(c.incomingAlert.isNotEmpty, accept);
      expect(c.sharing, isFalse);
    });
  }

  testWidgets('guardian request times out and late acceptance is ignored', (
    tester,
  ) async {
    final t = FakeTransport();
    final l = FakeLocation();
    final timed = LanternController(t, l, FakeProfile());
    await timed.initialize();
    await timed.start();
    t.emit('invitation');
    await timed.respond(true);
    t.emit('connected');
    await timed.requestGuardian();
    await tester.pump(const Duration(seconds: 35));
    expect(timed.guardianStatus, contains('expired'));
    t.emit(
      'data',
      data: Packet('guardianResponse', newId(), {'accepted': true}).encode(),
    );
    expect(timed.guardianAccepted, isFalse);
    await timed.requestGuardian();
    t.emit(
      'data',
      data: Packet('guardianResponse', newId(), {'accepted': true}).encode(),
    );
    expect(timed.guardianAccepted, isTrue);
    await timed.disconnect();
    t.emit('invitation');
    await timed.respond(true);
    t.emit('connected');
    expect(timed.guardianAccepted, isFalse);
    timed.dispose();
    await t.stream.close();
    await l.stream.close();
  });
  testWidgets(
    'foreground check-in expiry sends an alert and purges expired notes',
    (tester) async {
      final t = FakeTransport();
      final l = FakeLocation();
      final timed = LanternController(t, l, FakeProfile());
      await timed.initialize();
      await timed.start();
      t.emit('invitation');
      await timed.respond(true);
      t.emit('connected');
      await timed.requestGuardian();
      t.emit(
        'data',
        data: Packet('guardianResponse', newId(), {'accepted': true}).encode(),
      );
      timed.notes.add(
        Note(
          newId(),
          'Expired',
          true,
          DateTime.now(),
          Delivery.sent,
          expiresAt: DateTime.now().subtract(const Duration(seconds: 1)),
        ),
      );
      timed.armCheckIn(const Duration(minutes: 1));
      await tester.pump(const Duration(minutes: 1));
      expect(timed.notes, isEmpty);
      expect(timed.checkInUntil, isNull);
      final packets = t.calls
          .where((call) => call.$1 == 'send')
          .map((call) => Packet.decode(call.$2!['data'] as String));
      expect(packets.any((packet) => packet?.kind == 'guardianAlert'), isTrue);
      timed.dispose();
      await t.stream.close();
      await l.stream.close();
    },
  );
  test('navigation vector uses true north and shortest dateline distance', () {
    final east = vectorBetween(const Fix(0, 0, 0), const Fix(0, 1, 0));
    expect(east.distanceMeters, closeTo(111195, 1));
    expect(east.bearingDegrees, closeTo(90, 0.001));
    final dateline = vectorBetween(
      const Fix(0, 179.9, 0),
      const Fix(0, -179.9, 0),
    );
    expect(dateline.distanceMeters, closeTo(22239, 1));
    expect(
      () => vectorBetween(const Fix(double.nan, 0, 0), const Fix(0, 0, 0)),
      throwsArgumentError,
    );
  });
}
