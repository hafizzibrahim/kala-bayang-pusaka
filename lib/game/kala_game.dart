import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class KalaGame extends FlameGame {
  @override
  Color backgroundColor() => AppColors.abyssalBlack;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    // Core game components initialization will go here
  }
}
