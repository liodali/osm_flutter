import 'package:flutter/widgets.dart';
import 'package:flutter_osm_interface/flutter_osm_interface.dart';
import 'package:flutter_osm_plugin/src/common/osm_option.dart';
import 'package:flutter_osm_plugin/src/widgets/mobile_osm_flutter.dart';

Widget getWidget({
  required BaseMapController controller,
  UserTrackingOption? userTrackingOption,
  OnGeoPointClicked? onGeoPointClicked,
  OnGeoPointClicked? onGeoPointLongPress,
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
  ZoomOption zoomOption = const ZoomOption(),
  UserLocationMaker? userLocationMarker,
  Function(bool)? onMapIsReady,
  bool enableRotationByGesture = false,
  bool useTypedCameraRoute = true,
  bool useTypedMarkers = true,
  bool useTypedLayers = true,
  bool useTypedShapes = true,
  bool useTypedRoads = true,
  bool useTypedLocation = true,
  bool useTypedLocationUpdates = true,
  bool useTypedTracking = true,
  bool useTypedLocationIcons = true,
  bool useTypedLifecycleEvents = true,
  bool useTypedInteractionEvents = true,
  bool useTypedMarkerEvents = true,
  bool useTypedRoadEvents = true,
  bool useTypedLocationEvents = true,
  bool useTypedRegionEvents = true,
}) => MobileOsmFlutter(
  controller: controller,
  userTrackingOption: userTrackingOption ?? controller.initMapWithUserPosition,
  onGeoPointClicked: onGeoPointClicked,
  onGeoPointLongPress: onGeoPointLongPress,
  onLocationChanged: onLocationChanged,
  onMapMoved: onMapMoved,
  mapIsReadyListener: mapIsReadyListener,
  mapIsLoading: mapIsLoading,
  staticIconGlobalKeys: staticIconGlobalKeys,
  dynamicMarkerWidgetNotifier: dynamicMarkerWidgetNotifier,
  showZoomController: showZoomController,
  showDefaultInfoWindow: showDefaultInfoWindow,
  showContributorBadgeForOSM: showContributorBadgeForOSM,
  isPicker: isPicker,
  roadConfig: roadConfiguration ?? const RoadOption.empty(),
  staticPoints: staticPoints,
  globalKeys: globalKeys,
  onMapIsReady: onMapIsReady,
  userLocationMarker: userLocationMarker,
  zoomOption: zoomOption,
  enableRotationByGesture: enableRotationByGesture,
  useTypedMarkers: useTypedMarkers,
  useTypedLayers: useTypedLayers,
  useTypedShapes: useTypedShapes,
  useTypedRoads: useTypedRoads,
  useTypedLocation: useTypedLocation,
  useTypedLocationUpdates: useTypedLocationUpdates,
  useTypedTracking: useTypedTracking,
  useTypedLocationIcons: useTypedLocationIcons,
  useTypedLifecycleEvents: useTypedLifecycleEvents,
  useTypedInteractionEvents: useTypedInteractionEvents,
  useTypedMarkerEvents: useTypedMarkerEvents,
  useTypedRoadEvents: useTypedRoadEvents,
  useTypedLocationEvents: useTypedLocationEvents,
  useTypedRegionEvents: useTypedRegionEvents,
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
  this.zoomOption = const ZoomOption(),
  this.showZoomController = false,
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
  final bool useTypedCameraRoute;
  final bool useTypedMarkers;
  final bool useTypedLayers;
  final bool useTypedShapes;
  final bool useTypedRoads;
  final bool useTypedLocation;
  final bool useTypedLocationUpdates;
  final bool useTypedTracking;
  final bool useTypedLocationIcons;
  final bool useTypedLifecycleEvents;
  final bool useTypedInteractionEvents;
  final bool useTypedMarkerEvents;
  final bool useTypedRoadEvents;
  final bool useTypedLocationEvents;
  final bool useTypedRegionEvents;
  @override
  Widget build(BuildContext context) {
    return MobileOsmFlutter(
      controller: controller,
      userTrackingOption:
          userTrackingOption ?? controller.initMapWithUserPosition,
      onGeoPointClicked: onGeoPointClicked,
      onGeoPointLongPress: onGeoPointLongPress,
      onLocationChanged: onLocationChanged,
      onMapMoved: onMapMoved,
      mapIsReadyListener: mapIsReadyListener,
      mapIsLoading: mapIsLoading,
      staticIconGlobalKeys: staticIconGlobalKeys,
      dynamicMarkerWidgetNotifier: dynamicMarkerWidgetNotifier,
      showZoomController: showZoomController,
      showDefaultInfoWindow: showDefaultInfoWindow,
      showContributorBadgeForOSM: showContributorBadgeForOSM,
      isPicker: isPicker,
      roadConfig: roadConfiguration ?? const RoadOption.empty(),
      staticPoints: staticPoints,
      globalKeys: globalKeys,
      onMapIsReady: onMapIsReady,
      userLocationMarker: userLocationMarker,
      zoomOption: zoomOption,
      enableRotationByGesture: enableRotationByGesture,
      useTypedCameraRoute: useTypedCameraRoute,
      useTypedMarkers: useTypedMarkers,
      useTypedLayers: useTypedLayers,
      useTypedShapes: useTypedShapes,
      useTypedRoads: useTypedRoads,
      useTypedLocation: useTypedLocation,
      useTypedLocationUpdates: useTypedLocationUpdates,
      useTypedTracking: useTypedTracking,
      useTypedLocationIcons: useTypedLocationIcons,
      useTypedLifecycleEvents: useTypedLifecycleEvents,
      useTypedInteractionEvents: useTypedInteractionEvents,
      useTypedMarkerEvents: useTypedMarkerEvents,
      useTypedRoadEvents: useTypedRoadEvents,
      useTypedLocationEvents: useTypedLocationEvents,
      useTypedRegionEvents: useTypedRegionEvents,
    );
  }
}
