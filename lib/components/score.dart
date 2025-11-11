import 'dart:async';
import 'package:flame/components.dart';
import 'package:flame/text.dart';
import 'package:flappy_game/game.dart';
import 'package:flutter/material.dart';

class ScoreText extends TextComponent with HasGameRef<FlappyBirdGame> {
  ScoreText()
      : super(
          text: "0",
          textRenderer: TextPaint(
            style: TextStyle(
              color: Colors.grey.shade900,
              fontSize: 48,
              fontWeight: FontWeight.bold,
            ),
          ),
          anchor: Anchor.topCenter,
        );

  @override
  FutureOr<void> onLoad() {
    super.onLoad();
    position = Vector2(gameRef.size.x / 2, 24);
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    position = Vector2(size.x / 2, 24);
  }

  @override
  void update(double dt) {
    super.update(dt);
    final newText = gameRef.score.toString();
    if (text != newText) {
      text = newText;
    }
  }
}
