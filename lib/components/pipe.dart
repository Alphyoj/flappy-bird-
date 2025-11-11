import 'dart:async';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flappy_game/constants.dart';
import 'package:flappy_game/game.dart';

class Pipe extends SpriteComponent
    with CollisionCallbacks, HasGameRef<FlappyBirdGame> {
  final bool isTopPipe;
  bool scored = false;

  Pipe(
    Vector2 position,
    Vector2 size, {
    required this.isTopPipe,
  }) : super(
          position: position,
          size: size,
          anchor: Anchor.topLeft,
        );

  @override
  FutureOr<void> onLoad() async {
    await super.onLoad();

    // Load your sprites
    sprite = await Sprite.load(isTopPipe ? "pipe.png" : "redpipe.png");

    // ---- KEY FIX: use a narrower, inset hitbox to avoid early collisions ----
    // This trims ~15% from left/right and ~5% from top/bottom of the sprite.
    final insetX = size.x * 0.15;
    final insetTop = isTopPipe ? size.y * 0.05 : 0.0;
    final insetBottom = isTopPipe ? 0.0 : size.y * 0.05;

    add(
      RectangleHitbox(
        isSolid: true,
        collisionType: CollisionType.passive, // passive vs active (bird should be active)
        size: Vector2(size.x - insetX * 2, size.y - insetTop - insetBottom),
        position: Vector2(insetX, insetTop),
        anchor: Anchor.topLeft,
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Move left
    position.x -= groundscrollingspeed * dt; 
    


    // Score when bird passes right edge of TOP pipe
    if (!scored && isTopPipe && (position.x + size.x < gameRef.bird.position.x)) {
      scored = true;
      gameRef.incrementScore();
    }

    // Remove pipe when off-screen
    if (position.x + size.x <= 0) {
      removeFromParent();
    }
  }
}
