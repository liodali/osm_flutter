# Pigeon migration — quick reference

We moved supported map commands and native events to **Pigeon-generated,
type-safe platform channels**. The public `OSMFlutter` / `MapController`
API stays the same.

```mermaid
flowchart TD
    A[OSMFlutter + MapController] --> B[flutter_osm_interface]
    B --> C{Attach: check host capabilities}
    C -->|Supported + enabled| D[Pigeon channels]
    C -->|Opted out or older host| E[Legacy MethodChannel]
    D --> F[Native host: Kotlin or Swift]
    E --> F
    F --> G[Native map engine]
    F -->|Events through the selected route| B
    B -->|Callbacks and streams| A
```

- **Android:** `flutter_osm_android` owns the Kotlin host.
- **iOS/macOS:** `darwin/flutter_osm_plugin` owns the shared Swift host.
- **Default:** all `OSMOption.useTyped*` flags are `true`. Camera, markers,
  layers, shapes, road drawing and location commands use Pigeon when supported;
  migrated native events return through generated callbacks.
- **Routing:** each family is selected once per map attachment. Older hosts
  fall back before initialization; failed commands are never replayed through
  another transport. Some APIs intentionally remain legacy.
- **Opt out:** set a family's flag to `false`, for example
  `OSMOption(useTypedMarkers: false)`.
- **Optional Android JNI:** a separate direct command transport supplied by
  `flutter_osm_android_jni`; its events keep the legacy channel.
- **Web:** `flutter_osm_web` uses JavaScript interop and MapLibre.

The example's **home** page uses Pigeon; **old-home**, **simple** and **hook**
explicitly use legacy routes for comparison.

See [validation results and remaining checks](TYPED_ROUTES_VALIDATION.md)
and the [full API audit](flutter_osm_interface/pigeons/LEGACY_COMMAND_AUDIT.md).
