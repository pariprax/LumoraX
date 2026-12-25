# LumoraX

A cross-platform monitor brightness controller (MonitorControl-style) built with Flutter.

- **Phase 0 (current):** Flutter UI skeleton with fake displays, no native code yet.
- **Phase 1:** macOS display list + built-in brightness via Swift MethodChannel.
- **Phase 2:** External monitors over DDC/CI (IOAVService / I²C).
- **Phase 3:** Menu-bar popover UI with real sliders.
- **Phase 4:** Cursor-targeted OSD overlay.
- **Phase 5:** Global brightness keys (F1/F2).
- **Later:** Linux and Windows backends reusing the same Dart UI.

## Run

```sh
~/flutter/bin/flutter run -d macos
```

Flutter is installed at `~/flutter`; add it to your `PATH` to just use `flutter`.
