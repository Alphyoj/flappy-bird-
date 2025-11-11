import 'dart:async';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flappy_game/components/ground.dart';
import 'package:flappy_game/components/pipe.dart';
import 'package:flappy_game/constants.dart';
import 'package:flappy_game/game.dart';

class Bird extends SpriteComponent with CollisionCallbacks{



//bird position and size 

Bird() :super(position: Vector2(birdStartx, birdstartY),size: Vector2(birdwidth,birdheight));

//physical world properties 

double velocity =0;






@override
  FutureOr<void> onLoad() async {
 sprite =await Sprite.load("bird.png");

 add(RectangleHitbox());
  }


  void flap(){
    velocity=jumpstrength;
  }

  @override
  void update(double dt) {
velocity += gravity * dt;

position.y += velocity*dt;
  }

//collision with another objects
@override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    // TODO: implement onCollision
    super.onCollision(intersectionPoints, other);

    //check if bird collide with the ground

    if(other is Ground){
      (parent as FlappyBirdGame).gameover();
    }

        if(other is Pipe){
      (parent as FlappyBirdGame).gameover();
    }
  }


}