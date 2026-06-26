import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'core/theme/app_typography.dart';
import 'core/theme/app_colors.dart';
import 'ui/main_menu.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Force landscape orientation
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  
  // Hide status bar and navigation bar (Fullscreen Immersive Mode)
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Kala: Bayang Pusaka',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.abyssalBlack,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.kalaRed, 
          brightness: Brightness.dark,
          surface: AppColors.abyssalBlack,
        ),
        textTheme: AppTypography.textTheme,
        useMaterial3: true,
      ),
      home: const MainMenu(),
      debugShowCheckedModeBanner: false,
    );
  }
}
