import 'package:flutter/widgets.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:flutter_osm_web/flutter_osm_web.dart';

Widget getWidget({
  required BaseMapController controller,
  UserTrackingOption? userTrackingOption,
  OnGeoPointClicked? onGeoPointClicked,
  OnLocationChanged? onLocationChanged,
  OnMapMoved? onMapMoved,
  required ValueNotifier<bool> mapIsReadyListener,
  required ValueNotifier<Widget?> dynamicMarkerWidgetNotifier,
  List<StaticPositionGeoPoint> staticPoints = const [],
  Widget? mapIsLoading,
  required List<GlobalKey> globalKeys,
  required Map<String, GlobalKey> staticIconGlobalKeys,
  RoadOption? roadConfiguration,
  bool showZoomController = false,
  bool showDefaultInfoWindow = false,
  bool isPicker = false,
  bool showContributorBadgeForOSM = false,
  bool androidHotReloadSupport = false,
  ZoomOption zoomOption = const ZoomOption(),
  UserLocationMaker? userLocationMarker,
  Function(bool)? onMapIsReady,
  bool enableRotationByGesture = false,
}) => OsmWebWidget(
  controller: controller,
  userTrackingOption: userTrackingOption ?? controller.initMapWithUserPosition,
  staticPoints: staticPoints,
  onGeoPointClicked: onGeoPointClicked,
  onLocationChanged: onLocationChanged,
  onMapMoved: onMapMoved,
  mapIsReadyListener: mapIsReadyListener,
  mapIsLoading: mapIsLoading,
  staticIconGlobalKeys: staticIconGlobalKeys,
  globalKeys: globalKeys,
  dynamicMarkerWidgetNotifier: dynamicMarkerWidgetNotifier,
  isPicker: isPicker,
  roadConfiguration: roadConfiguration ?? const RoadOption.empty(),
  showDefaultInfoWindow: showDefaultInfoWindow,
  onMapIsReady: onMapIsReady,
  userLocationMarker: userLocationMarker,
  initZoom: zoomOption.initZoom,
  minZoomLevel: zoomOption.minZoomLevel,
  maxZoomLevel: zoomOption.maxZoomLevel,
  stepZoom: zoomOption.stepZoom,
);

class const OSMMapWidget({
  super.key,
  required this.controller,
  this.userTrackingOption,
  this.onGeoPointClicked,
  this.onGeoPointLongPress,
  this.onLocationChanged,
  this.onMapMoved,
  required this.mapIsReadyListener,
  required this.dynamicMarkerWidgetNotifier,
  this.onMapIsReady,
  this.staticPoints = const [],
  this.mapIsLoading,
  this.userLocationMarker,
  required this.globalKeys,
  required this.staticIconGlobalKeys,
  this.roadConfiguration,
  this.showZoomController = false,
  this.zoomOption = const ZoomOption(),
  this.showDefaultInfoWindow = false,
  this.isPicker = false,
  this.showContributorBadgeForOSM = false,
  this.enableRotationByGesture = false,
  this.useTypedCameraRoute = true,
  this.useTypedMarkers = true,
  this.useTypedLayers = true,
  this.useTypedShapes = true,
  this.useTypedRoads = true,
  this.useTypedLocation = true,
  this.useTypedLocationUpdates = true,
  this.useTypedTracking = true,
  this.useTypedLocationIcons = true,
  this.useTypedLifecycleEvents = true,
  this.useTypedInteractionEvents = true,
  this.useTypedMarkerEvents = true,
  this.useTypedRoadEvents = true,
  this.useTypedLocationEvents = true,
  this.useTypedRegionEvents = true,
}) extends StatelessWidget {
  final BaseMapController controller;
  final UserTrackingOption? userTrackingOption;
  final OnGeoPointClicked? onGeoPointClicked;
  final OnGeoPointClicked? onGeoPointLongPress;
  final OnLocationChanged? onLocationChanged;
  final OnMapMoved? onMapMoved;
  final ValueNotifier<bool> mapIsReadyListener;
  final ValueNotifier<Widget?> dynamicMarkerWidgetNotifier;
  final Function(bool)? onMapIsReady;
  final List<StaticPositionGeoPoint> staticPoints;
  final Widget? mapIsLoading;
  final UserLocationMaker? userLocationMarker;
  final List<GlobalKey> globalKeys;
  final Map<String, GlobalKey> staticIconGlobalKeys;
  final RoadOption? roadConfiguration;
  final bool showZoomController;
  final ZoomOption zoomOption;
  final bool showDefaultInfoWindow;
  final bool isPicker;
  final bool showContributorBadgeForOSM;
  final bool enableRotationByGesture;
  /// Accepted for signature compatibility; native generated routes do not
  /// apply to this platform.
  final bool useTypedCameraRoute;
  /// Accepted for signature compatibility; native generated routes do not
  /// apply to this platform.
  final bool useTypedMarkers;
  final bool useTypedLayers;
  final bool useTypedShapes;
  final bool useTypedRoads;
  final bool useTypedLocation;
  final bool useTypedLocationUpdates;
  final bool useTypedTracking;
  /// Accepted for signature compatibility; native generated routes do not
  /// apply to this platform.
  final bool useTypedLocationIcons;

  /// Accepted for signature compatibility; native generated routes do not
  /// apply to this platform.
  final bool useTypedLifecycleEvents;

  /// Accepted for signature compatibility; native generated routes do not
  /// apply to this platform.
  final bool useTypedInteractionEvents;

  /// Accepted for signature compatibility; native generated routes do not
  /// apply to this platform.
  final bool useTypedMarkerEvents;

  /// Accepted for signature compatibility; native generated routes do not
  /// apply to this platform.
  final bool useTypedRoadEvents;

  /// Accepted for signature compatibility; native generated routes do not
  /// apply to this platform.
  final bool useTypedLocationEvents;

  /// Accepted for signature compatibility; native generated routes do not
  /// apply to this platform.
  final bool useTypedRegionEvents;

  @override
  Widget build(BuildContext context) {
    return OsmWebWidget(
      controller: controller,
      userTrackingOption:
          userTrackingOption ?? controller.initMapWithUserPosition,
      staticPoints: staticPoints,
      onGeoPointClicked: onGeoPointClicked,
      onGeoPointLongPress: onGeoPointLongPress,
      onLocationChanged: onLocationChanged,
      onMapMoved: onMapMoved,
      mapIsReadyListener: mapIsReadyListener,
      mapIsLoading: mapIsLoading,
      staticIconGlobalKeys: staticIconGlobalKeys,
      globalKeys: globalKeys,
      dynamicMarkerWidgetNotifier: dynamicMarkerWidgetNotifier,
      isPicker: isPicker,
      roadConfiguration: roadConfiguration ?? const RoadOption.empty(),
      showDefaultInfoWindow: showDefaultInfoWindow,
      onMapIsReady: onMapIsReady,
      userLocationMarker: userLocationMarker,
      initZoom: zoomOption.initZoom,
      minZoomLevel: zoomOption.minZoomLevel,
      maxZoomLevel: zoomOption.maxZoomLevel,
      stepZoom: zoomOption.stepZoom,
      isStatic: controller is SimpleMapController,
    );
  }
}
