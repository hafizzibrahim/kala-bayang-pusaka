import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flame/game.dart';
import '../game/kala_game.dart';
import '../core/theme/app_colors.dart';
import 'settings_screen.dart';

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.abyssalBlack,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image Layer
          Positioned.fill(
            child: Image.asset(
              'assets/images/bg_main_menu.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                // Fallback in case the image file is not yet placed
                return Container(
                  color: AppColors.abyssalBlack,
                  child: const Center(
                    child: Text(
                      '[Gambar aset tidak ditemukan]\nMohon masukkan bg_main_menu.png ke assets/images/',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.fadedUI),
                    ),
                  ),
                );
              },
            ),
          ),
          
          // UI Layer
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 64.0, vertical: 32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Titles
                  Text(
                    'KALA',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontSize: 80,
                      height: 1.0,
                      letterSpacing: 4.0,
                    ),
                  ),
                  Text(
                    'BAYANG PUSAKA',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.kalaRed,
                      height: 1.0,
                      letterSpacing: 2.0,
                    ),
                  ),
                  
                  const SizedBox(height: 64),
                  
                  // Menu Items
                  _MenuButton(
                    title: 'START',
                    onTap: () {
                      Get.to(() => const GameScreen());
                    },
                  ),
                  const SizedBox(height: 16),
                  _MenuButton(
                    title: 'SETTINGS',
                    onTap: () {
                      Get.to(() => const SettingsScreen());
                    },
                  ),
                  const SizedBox(height: 16),
                  _MenuButton(
                    title: 'EXIT',
                    onTap: () {
                      SystemNavigator.pop();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _MenuButton({
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent, // Ensures the entire row area is clickable
        child: Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: AppColors.ghostWhite,
          ),
        ),
      ),
    );
  }
}

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget(
        game: KalaGame(),
      ),
    );
  }
}
