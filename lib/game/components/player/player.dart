import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../controllers/game_ui_controller.dart';
import '../../kala_game.dart';
import '../environment/ground.dart';
import '../enemies/dummy_enemy.dart';
import '../enemies/enemy_projectile.dart';
import '../enemies/enemy_melee_hitbox.dart';

enum PlayerState { idle, running, jumping, attacking, dashing, parrying }

class Player extends RectangleComponent
    with HasGameRef<KalaGame>, KeyboardHandler, CollisionCallbacks {
  
  // Physics constants
  final double gravity = 1000.0;
  final double jumpSpeed = -400.0;
  final double moveSpeed = 200.0;
  
  // Physics state
  Vector2 velocity = Vector2.zero();
  bool isOnGround = false;
  int facingDirection = 1; // 1 for right, -1 for left
  
  // State machine
  PlayerState state = PlayerState.idle;
  
  // Timers
  double attackTimer = 0;
  double dashTimer = 0;
  double parryTimer = 0;

  // Input state
  int moveInput = 0;

  Player({required super.position})
      : super(
          size: Vector2(50, 100),
          paint: Paint()..color = Colors.blue,
        );

  @override
  Future<void> onLoad() async {
    // Player's main hurtbox
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Handle timers and state transitions
    if (state == PlayerState.attacking) {
      attackTimer -= dt;
      if (attackTimer <= 0) {
        state = PlayerState.idle;
      }
    } else if (state == PlayerState.dashing) {
      dashTimer -= dt;
      if (dashTimer <= 0) {
        state = PlayerState.idle;
      }
    } else if (state == PlayerState.parrying) {
      parryTimer -= dt;
      if (parryTimer <= 0) {
        state = PlayerState.idle;
      }
    }

    // Apply gravity
    velocity.y += gravity * dt;

    // Apply movement if not in an action state
    if (state == PlayerState.idle || state == PlayerState.running || state == PlayerState.jumping) {
      velocity.x = moveInput * moveSpeed;
      if (moveInput != 0) {
        facingDirection = moveInput;
        if (isOnGround) state = PlayerState.running;
      } else if (isOnGround) {
        state = PlayerState.idle;
      }
    } else if (state == PlayerState.attacking || state == PlayerState.parrying) {
      // Cannot move while attacking or parrying
      velocity.x = 0;
    }
    // Dashing maintains its own high velocity applied in startDash()

    // Apply velocity to position
    position += velocity * dt;

    // Reset ground check for the next frame
    isOnGround = false;
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    // Movement
    final isLeft = keysPressed.contains(LogicalKeyboardKey.arrowLeft) || keysPressed.contains(LogicalKeyboardKey.keyA);
    final isRight = keysPressed.contains(LogicalKeyboardKey.arrowRight) || keysPressed.contains(LogicalKeyboardKey.keyD);

    moveInput = 0;
    if (isLeft) {
      moveInput = -1;
    } else if (isRight) {
      moveInput = 1;
    }

    // Action keys (only trigger on initial press, not hold)
    if (event is KeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.space && isOnGround && (state == PlayerState.idle || state == PlayerState.running)) {
        jump();
      } else if (event.logicalKey == LogicalKeyboardKey.keyJ && (state == PlayerState.idle || state == PlayerState.running)) {
        attack();
      } else if (event.logicalKey == LogicalKeyboardKey.keyK && (state == PlayerState.idle || state == PlayerState.running || state == PlayerState.jumping)) {
        dash();
      } else if (event.logicalKey == LogicalKeyboardKey.keyL && isOnGround && (state == PlayerState.idle || state == PlayerState.running)) {
        parry();
      }
    }

    return super.onKeyEvent(event, keysPressed);
  }

  void jump() {
    velocity.y = jumpSpeed;
    state = PlayerState.jumping;
    isOnGround = false;
  }

  void attack() {
    state = PlayerState.attacking;
    attackTimer = 0.2; // Attack duration
    
    // Spawn attack hitbox component
    final attackBox = AttackHitbox(
      position: Vector2(facingDirection == 1 ? size.x : -60, 20),
      size: Vector2(60, 40),
      duration: 0.2,
    );
    add(attackBox);
  }

  void dash() {
    state = PlayerState.dashing;
    dashTimer = 0.3; // Dash duration
    velocity.x = facingDirection * moveSpeed * 3; // Dash speed boost
    velocity.y = 0; // Prevent falling during dash
  }

  void parry() {
    state = PlayerState.parrying;
    parryTimer = 0.3;
    
    // Spawn parry visual component (shield-like)
    final parryEffect = ParryVisual(
      position: Vector2(facingDirection == 1 ? size.x : -20, 0),
      size: Vector2(20, size.y),
      duration: 0.3,
    );
    add(parryEffect);
  }
  
  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    if (other is EnemyProjectile || other is EnemyMeleeHitbox) {
      if (state == PlayerState.parrying) {
        print("PARRY SUCCESS! Damage negated.");
        other.removeFromParent();
      } else if (state == PlayerState.dashing) {
        print("Dodge! Projectile passed through.");
      } else {
        print("OUCH! Player hit.");
        other.removeFromParent();
        
        try {
          Get.find<GameUIController>().takeDamage(10);
        } catch (e) {
          print("GameUIController not found");
        }
      }
    }
    super.onCollisionStart(intersectionPoints, other);
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    if (other is Ground) {
      // Basic ground collision resolving
      if (velocity.y > 0) { // Falling
        // Check if collision is roughly on top of the ground
        final lowestPoint = position.y + size.y;
        final groundTop = other.position.y;
        // Allows for a small penetration margin (10 pixels) for fast falls
        if (lowestPoint - velocity.y * (1/60) <= groundTop + 10) { 
          // Snap to top of ground
          position.y = groundTop - size.y;
          velocity.y = 0;
          isOnGround = true;
          if (state == PlayerState.jumping) {
            state = moveInput != 0 ? PlayerState.running : PlayerState.idle;
          }
        }
      }
    }
    super.onCollision(intersectionPoints, other);
  }
}

// Temporary Attack Hitbox Component
class AttackHitbox extends RectangleComponent with CollisionCallbacks {
  double duration;

  AttackHitbox({required super.position, required super.size, required this.duration})
      : super(
          paint: Paint()..color = Colors.yellow.withOpacity(0.5),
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

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    if (other is DummyEnemy) {
      other.hit();
    }
    super.onCollisionStart(intersectionPoints, other);
  }
}

// Temporary Parry Visual Component
class ParryVisual extends RectangleComponent {
  double duration;

  ParryVisual({required super.position, required super.size, required this.duration})
      : super(
          paint: Paint()..color = Colors.cyanAccent.withOpacity(0.5),
        );

  @override
  void update(double dt) {
    super.update(dt);
    duration -= dt;
    if (duration <= 0) {
      removeFromParent();
    }
  }
}
