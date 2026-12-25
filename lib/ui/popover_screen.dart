import 'package:material_ui/material_ui.dart';

import '../models/display_info.dart';
import '../services/display_service.dart';
import '../theme.dart';
import 'display_slider.dart';

/// The dark brightness panel: one card per connected display.
///
/// Phase 0: loads fake displays from [DisplayService] and updates them in
/// memory. Phase 1 swaps the service internals for native calls.
class PopoverScreen extends StatefulWidget {
  const PopoverScreen({super.key});

  @override
  State<PopoverScreen> createState() => _PopoverScreenState();
}

class _PopoverScreenState extends State<PopoverScreen> {
  final DisplayService _service = DisplayService();

  /// Null while the first load is in progress.
  List<DisplayInfo>? _displays;

  @override
  void initState() {
    super.initState();
    _loadDisplays();
  }

  Future<void> _loadDisplays() async {
    final displays = await _service.getDisplays();
    if (!mounted) return;
    setState(() => _displays = displays);
  }

  void _onBrightnessChanged(DisplayInfo display, double value) {
    // 1. Update our own copy immediately so the slider feels native-fast.
    setState(() {
      _displays = [
        for (final item in _displays!)
          if (item.id == display.id)
            item.copyWith(brightness: value)
          else
            item,
      ];
    });

    // 2. Tell the platform (in Phase 0 this only updates the stub).
    _service.setBrightness(display.id, value);
  }

  @override
  Widget build(BuildContext context) {
    final displays = _displays;

    return Scaffold(
      backgroundColor: AppColors.window,
      body: displays == null
          ? const Center(
              child: SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.textMuted,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: displays.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final display = displays[index];
                return _DisplayCard(
                  display: display,
                  onBrightnessChanged: (value) =>
                      _onBrightnessChanged(display, value),
                );
              },
            ),
    );
  }
}

/// Rounded card for a single display: its name, percent and slider.
class _DisplayCard extends StatelessWidget {
  const _DisplayCard({
    required this.display,
    required this.onBrightnessChanged,
  });

  final DisplayInfo display;
  final ValueChanged<double> onBrightnessChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  display.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Text(
                '${display.brightness.round()}%',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.light_mode_outlined,
                size: 18,
                color: AppColors.textMuted,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: DisplaySlider(
                  value: display.brightness,
                  onChanged: onBrightnessChanged,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
