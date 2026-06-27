import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';

class Ground extends RectangleComponent {
  Ground({required super.position, required super.size})
      : super(
          paint: Paint()..color = Colors.green,
        );

  @override
  Future<void> onLoad() async {
    // Passive hitbox: things can collide into it, but it doesn't actively check for collisions
    add(RectangleHitbox(isSolid: true)..collisionType = CollisionType.passive);
  }
}
