import 'dart:math';
import 'package:flame/components.dart';
import 'package:flappy_game/components/pipe.dart';
import 'package:flappy_game/constants.dart';
import 'package:flappy_game/game.dart';

class PipeManager extends Component with HasGameRef<FlappyBirdGame> {
  double _spawnTimer = 0;

  static const double pipeInterval = 2.0; // seconds between spawns
  static const double pipeGap = 150.0; // gap between pipes
  static const double minPipeHeight = 50.0;
  static const double pipeWidth = 60.0;

  @override
  void update(double dt) {
    super.update(dt);
    _spawnTimer += dt;

    if (_spawnTimer > pipeInterval) {
      _spawnTimer = 0;
      _spawnPipePair();
    }
  }

  void _spawnPipePair() {
    final screenHeight = gameRef.size.y;

    final maxBottomPipeHeight =
        screenHeight - groundheight - pipeGap - minPipeHeight;

    final bottomHeight = minPipeHeight +
        Random().nextDouble() * (maxBottomPipeHeight - minPipeHeight);

    final topHeight = screenHeight - groundheight - pipeGap - bottomHeight;

    final bottomPipe = Pipe(
      Vector2(gameRef.size.x, screenHeight - groundheight - bottomHeight),
      Vector2(pipeWidth, bottomHeight),
      isTopPipe: false,
    );

    final topPipe = Pipe(
      Vector2(gameRef.size.x, 0),
      Vector2(pipeWidth, topHeight),
      isTopPipe: true,
    );

    gameRef.addAll([bottomPipe, topPipe]);
  }

  void reset() {
    _spawnTimer = 0;
    final pipes = gameRef.children.whereType<Pipe>().toList();
    for (final p in pipes) {
      p.removeFromParent();
    }
  }
}
