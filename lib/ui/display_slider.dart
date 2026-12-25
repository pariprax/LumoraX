import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// Minimal brightness slider (0..100).
///
/// Uses Flutter's built-in [Slider] with a rounded white-on-dark look.
/// Phase 3 can refine it to match the reference design exactly.
class DisplaySlider extends StatelessWidget {
  const DisplaySlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  /// Current brightness, 0..100.
  final double value;

  /// Called with a new brightness in 0..100 while dragging.
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        trackHeight: 28,
        activeTrackColor: AppColors.fill,
        inactiveTrackColor: AppColors.track,
        thumbColor: AppColors.fill,
        overlayColor: Colors.transparent,
        trackShape: const RoundedRectSliderTrackShape(),
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 14),
      ),
      child: Slider(
        value: value.clamp(0, 100),
        max: 100,
        onChanged: onChanged,
      ),
    );
  }
}
