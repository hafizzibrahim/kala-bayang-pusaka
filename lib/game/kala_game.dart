import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import 'components/player/player.dart';
import 'components/environment/ground.dart';
import 'components/enemies/dummy_enemy.dart';

class KalaGame extends FlameGame with HasCollisionDetection, HasKeyboardHandlerComponents {
  late Player player;

  @override
  Color backgroundColor() => AppColors.abyssalBlack;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    
    // Add Ground at the bottom
    final ground = Ground(
      position: Vector2(0, size.y - 40),
      size: Vector2(size.x, 40),
    );
    add(ground);

    // Add Dummy Enemy
    final dummy = DummyEnemy(
      position: Vector2(size.x - 200, size.y - 140),
      size: Vector2(50, 100),
    );
    add(dummy);

    // Add Player
    player = Player(
      position: Vector2(100, size.y - 200),
    );
    add(player);
  }
}
