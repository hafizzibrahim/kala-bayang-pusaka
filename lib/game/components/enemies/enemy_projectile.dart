import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';

class EnemyProjectile extends RectangleComponent with CollisionCallbacks {
  final Vector2 velocity = Vector2(-250.0, 0);

  EnemyProjectile({required super.position})
      : super(
          size: Vector2(20, 20),
          paint: Paint()..color = Colors.orange,
        );

  @override
  Future<void> onLoad() async {
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position += velocity * dt;

    // Despawn if it goes too far off-screen
    if (position.x < -100) {
      removeFromParent();
    }
  }
}
