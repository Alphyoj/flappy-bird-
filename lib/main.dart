import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flappy_game/game.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const StartScreen(),
    );
  }
}

// 🌟 Splash / Start Screen before the game starts
class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen>
    with SingleTickerProviderStateMixin {
  bool _showGame = false;

  @override
  Widget build(BuildContext context) {
    // When _showGame is true → show the actual Flame game
    if (_showGame) {
      return GameWidget(game: FlappyBirdGame());
    }

    // Otherwise, show the splash screen
    return GestureDetector(
      onTap: () {
        // Tap anywhere to start the game
        setState(() {
          _showGame = true;
        });
      },
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            // 🖼️ Background image
            Image.asset(
              'assets/images/day.png', 
              fit: BoxFit.cover,
            ),

            // Slight overlay for contrast
            Container(
              color: Colors.black.withOpacity(0.2),
            ),

            // Centered "Get Ready" / start image
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/images/message.png', 
                    width: 250,
                    fit: BoxFit.contain,
                  ),
                  
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
