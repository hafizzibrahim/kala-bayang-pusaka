import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flame/game.dart';
import '../game/kala_game.dart';
import '../core/theme/app_colors.dart';
import '../controllers/game_ui_controller.dart';
import 'settings_screen.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_animate/flutter_animate.dart';

class MainMenu extends StatefulWidget {
  const MainMenu({super.key});

  @override
  State<MainMenu> createState() => _MainMenuState();
}

class _MainMenuState extends State<MainMenu> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/videos/bg_main_menu.mp4')
      ..initialize().then((_) {
        _controller.setVolume(0); // Ensure it's muted
        _controller.setLooping(true); // Loop seamlessly
        _controller.play(); // Auto-play
        setState(() {}); // Refresh UI once initialized
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.abyssalBlack,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Video Layer
          Positioned.fill(
            child: (_controller.value.isInitialized
                ? SizedBox.expand(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: _controller.value.size.width,
                        height: _controller.value.size.height,
                        child: VideoPlayer(_controller),
                      ),
                    ),
                  )
                : Container(color: AppColors.abyssalBlack))
            .animate().fadeIn(duration: 1500.ms), // Fade in background smoothly
          ),

          // UI Layer
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 64.0,
                vertical: 32.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Game Logo
                  Image.asset(
                    'assets/images/kala_logo.png',
                    width: 200, // Reduced size
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Text(
                        'KALA BAYANG PUSAKA',
                        style: TextStyle(color: Colors.white),
                      );
                    },
                  ).animate(delay: 500.ms)
                   .fadeIn(duration: 800.ms)
                   .slideY(begin: -0.1, end: 0, curve: Curves.easeOutBack), // Slide down and fade

                  const SizedBox(height: 32),

                  // Menu Items
                  ...[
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
                  ].animate(interval: 200.ms, delay: 1000.ms)
                   .fadeIn(duration: 600.ms)
                   .slideY(begin: 0.3, end: 0, curve: Curves.easeOutQuad), // Pop up sequentially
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

  const _MenuButton({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent, // Ensures the entire row area is clickable
        child: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(color: AppColors.ghostWhite),
        ),
      ),
    );
  }
}

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize GameUIController so the player can take damage
    Get.put(GameUIController());
    
    return Scaffold(body: GameWidget(game: KalaGame()));
  }
}
