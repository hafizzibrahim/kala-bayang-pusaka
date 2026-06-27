import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';

class EnemyMeleeHitbox extends RectangleComponent with CollisionCallbacks {
  double duration;

  EnemyMeleeHitbox({required super.position, required super.size, this.duration = 0.3})
      : super(
          paint: Paint()..color = Colors.purple.withOpacity(0.5),
        );

  @override
  Future<void> onLoad() async {
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    duration -= dt;
    if (duration <= 0) {
      removeFromParent();
    }
  }
}
