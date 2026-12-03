import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_osm_interface/flutter_osm_interface.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:flutter_osm_plugin/src/widgets/mobile_osm_flutter.dart';
import 'package:flutter_test/flutter_test.dart';

/// `OSMFlutter.onGeoPointLongPress` used to be dropped between the public
/// widget and the mobile map, so a marker long press never reached the
/// application on any platform (the engine's missing Apple long press had
/// been hiding it).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  testWidgets('OSMFlutter hands onGeoPointLongPress to the mobile map', (
    tester,
  ) async {
    // Keep platform-view creation unresolved: no native map is created.
    messenger.setMockMethodCallHandler(
      SystemChannels.platform_views,
      (_) => Completer<dynamic>().future,
    );
    addTearDown(
      () => messenger.setMockMethodCallHandler(
        SystemChannels.platform_views,
        null,
      ),
    );
    final controller = MapController.withPosition(
      initPosition: GeoPoint(latitude: 47, longitude: 8),
    );
    addTearDown(controller.dispose);
    var longPresses = <GeoPoint>[];
    void onLongPress(GeoPoint point) => longPresses.add(point);

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: OSMFlutter(
          controller: controller,
          osmOption: const OSMOption(),
          onGeoPointLongPress: onLongPress,
        ),
      ),
    );
    await tester.pump();

    final maps = tester.widgetList<MobileOsmFlutter>(
      find.byType(MobileOsmFlutter),
    );
    expect(maps, isNotEmpty, reason: 'the public widget must build a map');
    for (final map in maps) {
      expect(map.onGeoPointLongPress, same(onLongPress));
    }
  });
}
