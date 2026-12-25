import '../models/display_info.dart';

/// The single entry point the UI uses to talk to the platform.
///
/// Phase 0: in-memory stub with two fake displays, so the UI can be built and
/// hot-reloaded without any native code.
///
/// Phase 1: replace the bodies of these methods with calls to a
/// `MethodChannel('lumorax/displays')`. The UI will not need to change.
class DisplayService {
  final List<DisplayInfo> _displays = [
    const DisplayInfo(
      id: 1,
      name: 'Color LCD',
      isBuiltin: true,
      supportsDdc: false,
      brightness: 72,
    ),
    const DisplayInfo(
      id: 2,
      name: 'R27qe Gen2',
      isBuiltin: false,
      supportsDdc: true,
      brightness: 45,
    ),
  ];

  /// Returns every connected display with its current brightness.
  Future<List<DisplayInfo>> getDisplays() async {
    // Small delay mimics asking the native side.
    await Future<void>.delayed(const Duration(milliseconds: 150));
    return List<DisplayInfo>.unmodifiable(_displays);
  }

  /// Sets brightness (0..100) for one display.
  Future<void> setBrightness(int id, double percent) async {
    final index = _displays.indexWhere((display) => display.id == id);
    if (index == -1) return;
    _displays[index] = _displays[index].copyWith(
      brightness: percent.clamp(0, 100).toDouble(),
    );
  }
}
