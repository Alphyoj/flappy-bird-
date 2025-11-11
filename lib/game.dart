import 'dart:async';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flame/components.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import 'package:flappy_game/components/background.dart';
import 'package:flappy_game/components/bird.dart';
import 'package:flappy_game/components/ground.dart';
import 'package:flappy_game/components/pipe_manager.dart';
import 'package:flappy_game/components/score.dart';
import 'package:flappy_game/constants.dart';

class FlappyBirdGame extends FlameGame with TapDetector, HasCollisionDetection {
  late Bird bird;
  late Background background;
  late Ground ground;
  late PipeManager pipeManager;
  late ScoreText scoreText;

  bool isGameOver = false;
  int score = 0;

  
  @override
  bool get debugMode => false;

  
  late AudioPool _wingPool;
  late AudioPool _pointPool;
  late AudioPool _hitPool;
  late AudioPool _diePool;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

   
    await FlameAudio.audioCache.loadAll([
      'wing.ogg',
      'point.ogg',
      'hit.ogg',
      'die.wav',
    ]);
    _wingPool = await FlameAudio.createPool('wing.ogg', maxPlayers: 4);
    _pointPool = await FlameAudio.createPool('point.ogg', maxPlayers: 2);
    _hitPool = await FlameAudio.createPool('hit.ogg', maxPlayers: 1);
    _diePool = await FlameAudio.createPool('die.wav', maxPlayers: 1);

    background = Background(size);
    add(background);

    bird = Bird();
    add(bird);

    ground = Ground();
    add(ground);

    pipeManager = PipeManager();
    add(pipeManager);

    scoreText = ScoreText();
    add(scoreText);
  }

  @override
  void onTap() {
    if (isGameOver) {
      _dismissDialogsAndRestart();
      return;
    }
    bird.flap();
    _wingPool.start();
  }

  void incrementScore() {
    score += 1;
    _pointPool.start();
  }

  void gameover() {
    if (isGameOver) return;

    isGameOver = true;
    pauseEngine();

    _hitPool.start();
    Future.delayed(const Duration(milliseconds: 220), _diePool.start);

    _showGameOverDialog();
  }

  void _showGameOverDialog() {
    final ctx = buildContext!;
    showGeneralDialog(
      context: ctx,
      barrierLabel: 'Game Over',
      barrierDismissible: true, // tapping outside still restarts
      barrierColor: Colors.black.withAlpha(128),
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (context, anim1, anim2) {
        return Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 320,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 24,
                    spreadRadius: 2,
                    color: Color(0x33000000),
                    offset: Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // PNG banner (put at assets/images/gameover.png)
                  Image.asset(
                    'assets/images/gameover.png',
                    height: 80,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Score: $score',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Small, attractive pill button
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(120, 38), // smaller
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      shape: const StadiumBorder(),
                      elevation: 2,
                      backgroundColor: const Color(0xFFFFA726), // warm orange
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _dismissDialogsAndRestart,
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text(
                      'Restart',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, anim, _, child) {
        return Transform.scale(
          scale: 0.92 + 0.08 * anim.value,
          child: Opacity(opacity: anim.value, child: child),
        );
      },
    ).then((_) {
      // If user tapped outside the dialog, it dismisses—then restart
      if (isGameOver) _dismissDialogsAndRestart();
    });
  }

  void _dismissDialogsAndRestart() {
    final ctx = buildContext;
    if (ctx != null) {
      Navigator.of(ctx, rootNavigator: true).maybePop();
    }
    resetGame();
  }

  void resetGame() {
    score = 0;
    bird.position = Vector2(birdStartx, birdstartY);
    bird.velocity = 0;
    pipeManager.reset();
    isGameOver = false;
    resumeEngine();
  }
}
