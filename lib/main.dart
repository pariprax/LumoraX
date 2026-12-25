import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import 'ui/popover_screen.dart';

void main() {
  runApp(const LumoraXApp());
}

class LumoraXApp extends StatelessWidget {
  const LumoraXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LumoraX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.window,
      ),
      home: const PopoverScreen(),
    );
  }
}
