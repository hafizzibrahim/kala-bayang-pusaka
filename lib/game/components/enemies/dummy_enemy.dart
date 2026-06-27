import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import '../../kala_game.dart';
import 'enemy_projectile.dart';
import 'enemy_melee_hitbox.dart';

class DummyEnemy extends RectangleComponent with CollisionCallbacks, HasGameRef<KalaGame> {
  double projectileTimer = 0;
  double meleeCooldown = 0;

  DummyEnemy({required super.position, required super.size})
      : super(
          paint: Paint()..color = Colors.red,
        );

  @override
  Future<void> onLoad() async {
    // Active hitbox to detect attacks
    add(RectangleHitbox()..collisionType = CollisionType.active);
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    if (meleeCooldown > 0) {
      meleeCooldown -= dt;
      if (meleeCooldown < 0) meleeCooldown = 0;
    }

    // Check distance to player
    final distance = position.distanceTo(game.player.position);

    if (distance > 150) {
      // Shooting logic
      projectileTimer += dt;
      if (projectileTimer >= 2.5) {
        projectileTimer = 0;
        final projectile = EnemyProjectile(
          position: Vector2(position.x - 20, position.y + size.y / 2 - 10), // Center left
        );
        parent?.add(projectile);
      }
    } else {
      // Melee logic
      projectileTimer = 0; // Reset projectile timer when in melee range
      if (meleeCooldown == 0) {
        meleeCooldown = 2.0;
        // Spawn melee hitbox facing player (left side)
        final meleeBox = EnemyMeleeHitbox(
          position: Vector2(-40, size.y / 2 - 20),
          size: Vector2(40, 40),
        );
        add(meleeBox);
      }
    }
  }

  void hit() {
    print("Enemy Hit!");
  }
}
