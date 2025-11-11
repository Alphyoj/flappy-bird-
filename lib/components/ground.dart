import 'dart:async';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flappy_game/constants.dart';
import 'package:flappy_game/game.dart';

// ignore: deprecated_member_use
class Ground extends SpriteComponent with HasGameRef<FlappyBirdGame>,CollisionCallbacks{
  Ground () :super();


  @override
  FutureOr<void> onLoad() async {
size =Vector2(2*gameRef.size.x, groundheight);
position =Vector2(0, gameRef.size.y-groundheight);

sprite =await Sprite.load("base.png");

add(RectangleHitbox());
  }

  @override
  void update(double dt) {
position.x -= groundscrollingspeed*dt;

if(position.x + size.x/2 <=0){
  position.x =0;
}
  }
}