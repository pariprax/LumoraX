/// One physical display and its current brightness.
///
/// Keep this plain and serializable: from Phase 1 on it will be built from
/// the Swift side of the MethodChannel.
class DisplayInfo {
  const DisplayInfo({
    required this.id,
    required this.name,
    required this.isBuiltin,
    required this.supportsDdc,
    required this.brightness,
  });

  /// Platform display ID (CGDirectDisplayID on macOS).
  final int id;

  /// Human readable name, e.g. "Color LCD" or "R27qe Gen2".
  final String name;

  /// True for the MacBook's own panel.
  final bool isBuiltin;

  /// True when external brightness can be controlled over DDC/CI.
  final bool supportsDdc;

  /// Brightness in percent, 0..100.
  final double brightness;

  DisplayInfo copyWith({double? brightness}) {
    return DisplayInfo(
      id: id,
      name: name,
      isBuiltin: isBuiltin,
      supportsDdc: supportsDdc,
      brightness: brightness ?? this.brightness,
    );
  }
}
