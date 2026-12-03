import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:flutter_osm_plugin/src/common/location_permission.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('flutter.baseflow.com/permissions/methods');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  for (final permission in [
    Permission.locationWhenInUse,
    Permission.locationAlways,
  ]) {
    for (final status in PermissionStatus.values) {
      test(
        '$permission preserves $status through the Android channel',
        () async {
          messenger.setMockMethodCallHandler(channel, (call) async {
            expect(call.method, 'requestPermissions');
            expect(call.arguments, [permission.value]);
            return {permission.value: status.index};
          });

          expect(await requestLocationPermission(permission), status);
        },
      );
    }
  }

  test('missing permission response is denied', () async {
    messenger.setMockMethodCallHandler(channel, (_) async => <int, int>{});

    expect(
      await requestLocationPermission(Permission.locationWhenInUse),
      PermissionStatus.denied,
    );
  });

  test('native permission errors propagate', () async {
    messenger.setMockMethodCallHandler(channel, (_) async {
      throw PlatformException(code: 'request_failed');
    });

    await expectLater(
      requestLocationPermission(Permission.locationWhenInUse),
      throwsA(
        isA<PlatformException>().having(
          (error) => error.code,
          'code',
          'request_failed',
        ),
      ),
    );
  });

  group('a denied permission fails the command before it reaches the host', () {
    const osmChannel = MethodChannel("plugins.dali.hamza/osmview_0");
    late List<String> hostCalls;

    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      hostCalls = [];
      messenger.setMockMethodCallHandler(channel, (_) async => {});
      // Both requests answer "denied".
      messenger.setMockMethodCallHandler(channel, (call) async {
        return {(call.arguments as List).single: PermissionStatus.denied.index};
      });
      messenger.setMockMethodCallHandler(osmChannel, (call) async {
        hostCalls.add(call.method);
        return null;
      });
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      messenger.setMockMethodCallHandler(channel, null);
      messenger.setMockMethodCallHandler(osmChannel, null);
    });

    testWidgets('startLocationUpdating throws GeoPointException', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final controller = MapController.withPosition(
        initPosition: GeoPoint(latitude: 47, longitude: 8),
      );
      addTearDown(controller.dispose);

      await expectLater(
        controller.startLocationUpdating(),
        throwsA(
          isA<GeoPointException>().having(
            (error) => error.errorMessage(),
            'message',
            'Location permission not granted',
          ),
        ),
      );
      expect(
        hostCalls.where((method) => method.startsWith('startLocation')),
        isEmpty,
        reason: 'a denied request must not reach the host',
      );
    });

    testWidgets('enableTracking throws GeoPointException', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final controller = MapController.withPosition(
        initPosition: GeoPoint(latitude: 47, longitude: 8),
      );
      addTearDown(controller.dispose);

      await expectLater(
        controller.enableTracking(),
        throwsA(
          isA<GeoPointException>().having(
            (error) => error.errorMessage(),
            'message',
            'Location permission not granted',
          ),
        ),
      );
      expect(
        hostCalls.where((method) => method.toLowerCase().contains('track')),
        isEmpty,
        reason: 'the host must not see a tracking start without permission',
      );
    });
  });
}
