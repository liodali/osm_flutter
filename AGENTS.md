# OSM Flutter — Agent Guide

## Overview

Flutter plugin for OpenStreetMap supporting **Android**, **iOS**, **macOS**, and **Web**. Uses a **federated plugin architecture** with 5 packages.

| Package | Role | Current Version |
|---|---|---|
| `flutter_osm_plugin` | Main plugin, shared widgets/controllers, and shared iOS/macOS Darwin host | 4.0.0 |
| `flutter_osm_interface` | Platform interface, typed transports, events, and shared types | 1.8.0 |
| `flutter_osm_android` | Endorsed Android host and MethodChannel transport | 0.4.0 |
| `flutter_osm_android_jni` | Optional Dart JNI command transport for the Android host | 0.3.0 |
| `flutter_osm_web` | Web platform implementation (HTML/JS interop) | 2.1.0 |

## Architecture

### Federated Plugin Pattern

```
flutter_osm_plugin (main/app-facing)
  ├── depends on flutter_osm_interface
  ├── endorses and depends on flutter_osm_android
  ├── endorses and depends on flutter_osm_web
  ├── darwin/      → shared iOS/macOS Swift package (SPM, sharedDarwinSource)
  ├── ios/         → frozen CocoaPods legacy snapshot (never edit)
  └── lib/         → shared widgets/controllers

flutter_osm_interface
  └── lib/src/    → platform contracts, typed Android transport/events, types

flutter_osm_android (endorsed Android host)
  ├── depends on flutter_osm_interface
  ├── android/    → platform view, sessions, Kotlin JNI bridge
  └── lib/        → MethodChannel Android transport

flutter_osm_android_jni (optional add-on)
  ├── depends on flutter_osm_interface + flutter_osm_android host
  ├── lib/        → JNI transport + checked-in jnigen bindings
  └── tool/       → JNI binding generator

flutter_osm_web
  ├── depends on flutter_osm_interface
  └── lib/src/    → Web implementation via HtmlElementView + JS interop
```

### Key Abstractions

- `OSMPlatform` (`flutter_osm_interface`) — base platform interface using `plugin_platform_interface`
- `MobileOSMPlatform` extends `OSMPlatform` — adds mobile-only methods (markers, roads, tracking, shapes)
- `MethodChannelOSM` — legacy/default Android/iOS implementation via `MethodChannel`
- `AndroidMapTransport` — typed Android command/event boundary owned by the interface package
- `AndroidMapController` — typed controller; defaults to MethodChannel and accepts an injected transport factory
- `JniAndroidMapTransport` — optional JNI command plane; events/location remain on MethodChannel
- `WebOsmController` / `OsmWebPlatform` — web implementation via JS interop

## Directory Structure

```
osm_flutter/
├── darwin/                    # Shared iOS/macOS Swift package (SPM)
│   └── flutter_osm_plugin/    # Package.swift, Sources/flutter_osm_plugin
├── ios/                       # Frozen CocoaPods legacy snapshot (never edit)
│   ├── flutter_osm_plugin.podspec
│   ├── flutter_osm_plugin/Sources/  # Source snapshot for the podspec
│   ├── Assets/en.json
│   └── README.md
├── lib/
│   ├── flutter_osm_plugin.dart           # Library exports
│   └── src/
│       ├── controller/
│       │   ├── map_controller.dart         # Main MapController (mobile)
│       │   ├── picker_map_controller.dart
│       │   ├── simple_map_controller.dart
│       │   └── osm/                       # OSMController state holder
│       ├── widgets/
│       │   ├── mobile_osm_flutter.dart     # Mobile map widget
│       │   ├── picker_location.dart
│       │   ├── custom_picker_location.dart
│       │   ├── static_osm.dart
│       │   ├── copyright_osm_widget.dart
│       │   ├── stub.dart                   # Web/mobile stubs
│       │   └── platform/                 # Platform-specific widget shims
│       ├── common/                       # Utilities, exceptions
│       └── osm_flutter.dart              # Main OSMFlutter widget
├── flutter_osm_interface/
│   └── lib/src/
│       ├── osm_interface.dart            # OSMPlatform + MobileOSMPlatform
│       ├── channel/
│       │   └── osm_method_channel.dart   # MethodChannelOSM
│       ├── types/                        # GeoPoint, RoadInfo, BoundingBox, etc.
│       ├── common/                       # OSMEvent, utilities, exceptions
│       ├── map_controller/               # BaseMapController, IBaseMapController
│       ├── osm_controller/               # Abstract OSMController
│       └── mixin/                        # Android lifecycle, OSM mixins
├── flutter_osm_android/
│   ├── android/                         # Native Android host and Kotlin tests
│   ├── lib/src/android_transport/       # MethodChannel transport + factory
│   └── test/                            # Dart transport tests
├── flutter_osm_android_jni/
│   ├── lib/src/android_jni/             # Probe + checked-in jnigen output
│   ├── lib/src/android_transport/       # Optional JNI transport + factory
│   └── tool/generate_jni.dart           # Binding regeneration
├── flutter_osm_web/
│   └── lib/src/
│       ├── web_platform.dart             # OsmWebPlatform registration
│       ├── osm_web.dart                  # OsmWebWidget (HtmlElementView)
│       ├── controller/
│       │   └── web_osm_controller.dart   # WebOsmController
│       ├── channel/
│       │   └── method_channel_web.dart   # Web method channel
│       ├── interop/                      # JS interop bindings
│       ├── asset/                        # map.html, map.js, osm_interop.js
│       └── mixin_web.dart                # Web-specific controller mixin
└── example/                  # Demo app
    ├── android/
    │   └── app/build.gradle.kts    # compileSdk 37, minSdk 26
    ├── ios/
    ├── macos/                      # macOS runner (12.0+, SPM, network +
    │                               # location entitlements in the host only)
    └── lib/                        # Example UI
```

## Native Implementation Notes

### Android
- **Language**: Kotlin
- **Map Engine**: Native OSM views (osmdroid or similar)
- **Compile SDK**: 37
- **Host Min SDK**: 26 (**example app Min SDK**: 26); mapscore is unconditional
- **Ownership**: `flutter_osm_android/android/`
- **Key Classes**: `FlutterOsmPlugin`, `OsmFactory`, lifecycle management
- **Build**: AGP 9.3.1+ / Gradle 9.5.0+, built-in Kotlin / public AGP DSL, JVM target 17

### iOS (shared Darwin)
- **Flutter baseline**: 3.47.0+ for the main plugin and example; validated with 3.47.1
- **Language**: Swift
- **Map Engine**: OSMFlutterFramework (SPM, pinned `OSMMapCoreIOSFramework` 0.9.3 / maps-core 4.0.1-spm.3)
- **Min iOS**: 15.6 (framework requires iOS 14)
- **Toolchain**: Xcode 26+ / Swift 6.2+ (framework uses `swift-tools-version:6.2`)
- **Location**: `darwin/flutter_osm_plugin/` (one SPM package, selected by
  `sharedDarwinSource: true` in the root `pubspec.yaml`; macOS support lands there too)
  — internal layout: `Shared/` (MapSession + MapMethodHandler + models + RoadManager),
  `Platform/ApplePlatformUtilities.swift`, `iOS/IOSMapViewFactory.swift`,
  `macOS/MacOSMapViewFactory.swift`; guard platform code with
  `#if canImport(Flutter)` / `#if canImport(FlutterMacOS)`
- **Package/target**: `flutter_osm_plugin`, product `flutter-osm-plugin`,
  plugin class `FlutterOsmPlugin`, view ID `plugins.dali.hamza/osmview`
- **CocoaPods**: frozen at `ios/flutter_osm_plugin.podspec` + never-edit source
  snapshot in `ios/` (see `ios/README.md`); never edit `ios/`

### Web
- **Rendering**: `HtmlElementView` embedding an HTML/JS map
- **Interop**: `dart:js_interop` / `package:web` for JS bridge
- **Assets**: `map.html`, `map.js`, `osm_interop.js` loaded from package assets
- **Removed**: `package_info_plus` dependency (v1.4.4)

## Key Technical Rules

1. **Never use `dart:io`** for platform checks. Use `defaultTargetPlatform` from `package:flutter/foundation.dart` instead (Android/iOS/web-safe).
2. **Web compatibility**: Any widget using `Platform.isAndroid` or `Platform.isIOS` will crash on web. Always guard with `defaultTargetPlatform` or `kIsWeb`.
3. **Federated plugin changes**: Update `flutter_osm_interface` first, then host implementations, optional direct transports (`flutter_osm_android_jni`), Web when relevant, and finally the main public API.
4. **JNI ownership**: `flutter_osm_android` owns `OsmAndroidBridge.kt` and native sessions. `flutter_osm_android_jni` owns only the Dart JNI runtime integration, generated bindings, and transport.
5. **Fallback safety**: Select JNI/MethodChannel during attach. Never replay a state-changing command through another backend after initialization starts.
6. **Path vs published deps**: During development, packages use `path:` dependencies. For release, switch to caret (`^`) constraints.
7. **Asset loading**: Web assets (JS/HTML) are loaded from `packages/flutter_osm_web/src/asset/` via Flutter asset system.
8. **Typed routes are the default**: every `OSMOption.useTyped*` flag (and its widget-shim default) is `true`. Keep the legacy `MethodChannel` route intact — older hosts, explicit opt-outs and JNI attachments depend on it. A new platform method follows the negotiation contract (probe → freeze per command family; select the delivery route before initialization for event families; never replay a command through the other route). Changing a default needs a conscious update of the harness guard in `example/integration_test/typed_routes_parity_test.dart` and of `TYPED_ROUTES_VALIDATION.md`. The harness records the negotiated route per attachment and covers the command families; tap events need real touches and run through `example/lib/typed_routes_tap_probe.dart` + `example/tool/typed_routes_tap_injector.py` (`flutter test` cannot deliver them to the platform view).
9. **Example parity baseline**: the `old-home`, `simple` and `hook` pages opt out via `legacyOsmOption` (`example/lib/src/common/legacy_routes.dart`); the home page states the typed flags explicitly. Keep both sides when touching example options.

## Release Scripts

| Script | Purpose |
|---|---|
| `update_versions.py` | Update dependency versions in pubspecs (no publish) |
| `check_pubspec_release.py` | Check pub.dev versions, optionally publish inner packages, then update root deps |
| `pre_release.py` | Git tag-based release trigger (uses tags like `flutter_osm_interface-v1.4.0`) |

### update_versions.py usage

```bash
python3 update_versions.py --mode all
python3 update_versions.py --mode android
python3 update_versions.py --mode jni
python3 update_versions.py --mode osm --version-type upperbound
```

Modes:
- `interface` — validates the no-internal-dependency package as a no-op
- `web` — updates Web → interface
- `android` — updates Android → interface
- `jni` — updates JNI → interface + Android
- `osm` — updates root → interface + Android + Web and rejects a root JNI dependency
- `all` — runs Web, Android, JNI, then root in dependency order

Version types:
- `caret` (default) — `^1.5.0`
- `upperbound` — `">=1.5.0 <1.6.0"`

### check_pubspec_release.py usage

```bash
python3 check_pubspec_release.py --scope root-release
python3 check_pubspec_release.py --scope inner
python3 check_pubspec_release.py --scope inner --include-optional-jni --publish
```

`root-release` requires interface, Web, Android, and JNI to exist on pub.dev, then updates only root hosted constraints. `inner --publish` requires dependency constraints to be prepared and committed before publishing missing packages.

## GitHub Actions Workflows

Apple validation runs locally: Dart/browser regression tests, macOS session
XCTest, and macOS/iOS simulator example builds. Hosted Apple CI and native cache
optimization are excluded from the current macOS work.
See `APPLE_TESTING.md` for local commands and concurrency boundaries. Keep Apple
builds sequential when sharing an Xcode derived-data directory. Location uses
native permission checks/requests on both Apple platforms; host applications own
usage descriptions, entitlements, permission UX, and live-location validation.

| Workflow | Trigger | Purpose |
|---|---|---|
| `publish.yaml` | `vX.Y.Z` tag | Publish main plugin to pub.dev |
| `build_packages.yaml` | `flutter_osm_interface-vX.Y.Z` / `flutter_osm_web-vX.Y.Z` tags | Publish established inner packages |
| `base_publish_pcks.yaml` | Reusable | OIDC-based pub.dev publishing |
| `deploy_example_android.yaml` | `app-vX.Y.Z` tag or manual | Build AAB + deploy to Google Play |

> `flutter_osm_android_jni` and `flutter_osm_android` were first published manually (0.1.0, 2026-10-12) because pub.dev OIDC cannot create a new package. Automated publishing must be enabled once on each package's pub.dev admin page; after that the `flutter_osm_android(-_jni)?-vX.Y.Z` tags in `build_packages.yaml` release them via OIDC.

### Deploy Example Android
- **Trigger**: `git tag app-v1.2.3 && git push origin app-v1.2.3` → auto-deploys to **internal** track
- **Manual**: Any track (`internal`, `alpha`, `beta`, `production`)
- **Secrets required**: `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_PASSWORD`, `KEY_ALIAS`, `GOOGLE_PLAY_SERVICE_ACCOUNT_JSON`

## Example App

- **Package**: `hamza.dali.flutter_osm_plugin_example`
- **Compile SDK**: 37
- **Min SDK**: 26
- **NDK**: 28.2.13676358
- **Signing**: Reads `android/key.properties` for release signing
- **Build**: `flutter build appbundle --release` (in `example/`)

## Common Tasks

### Adding a new platform method
1. Add method signature to `OSMPlatform` or `MobileOSMPlatform` in `flutter_osm_interface`
2. Implement in `MethodChannelOSM` (Android/iOS)
3. Implement in `WebOsmController` / `OsmWebPlatform` (web)
4. Expose via `MapController` in main plugin

### Adding a typed Android command
1. Add the typed method/model to `flutter_osm_interface`.
2. Implement MethodChannel serialization in the host plugin.
3. Add the operation to `MapSession` and `MapscoreMapSession`.
4. Add the flat JNI façade method in `OsmAndroidBridge.kt` when JNI is useful.
5. Regenerate bindings from `flutter_osm_android_jni/tool/generate_jni.dart`.
6. Implement the JNI transport method and run interface, host, JNI, and device parity tests.

### Updating versions for release
```bash
# 1. Update inner package versions in their pubspec.yaml files manually
# 2. Run version updater
python3 update_versions.py --mode all

# 3. Check & publish
python3 check_pubspec_release.py --publish

# 4. Update main plugin version, then publish
flutter pub publish -f
```

### Building example release
```bash
cd example
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

## Dependencies

### Main Plugin
- `flutter_osm_interface: ^1.8.0`
- `flutter_osm_web: ^2.1.0`
- `flutter_osm_android: ^0.4.0` (endorsed)
- `dio: ^5.11.1`, `routing_client_dart: ^1.0.8`, `google_polyline_algorithm: ^3.1.0`
- `permission_handler: ^12.0.3`, `url_launcher: ^6.3.2`

### Interface
- `plugin_platform_interface: ^2.1.8`
- `stream_transform: ^2.1.1`
- `google_polyline_algorithm: ^3.1.0`
- `dio: ^5.11.1`

### Android JNI add-on
- `jni: ^1.0.3`
- `jnigen: ^0.17.0` (development only)
- `flutter_osm_interface: ^1.8.0`
- `flutter_osm_android: ^0.4.0`

### Web
- `web: ^1.1.2`
- `stream_transform: ^2.1.0`
- `routing_client_dart: ^1.0.8`
- `dio: ^5.9.0`
- `flutter_osm_interface: ^1.8.0`
