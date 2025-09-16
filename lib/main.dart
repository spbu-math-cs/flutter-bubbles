import 'dart:math';
import 'package:flutter/material.dart';
import 'bubble.dart';

void main() {
  runApp(const MyApp());
}

/// Model class to hold bubble data
class BubbleData {
  final double left;
  final double top;
  final bool isDark;
  final double size;
  const BubbleData({required this.left, required this.top, required this.isDark, required this.size});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bubbles',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlueAccent),
      ),
      home: const MyHomePage(title: 'Bubbles generator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final Random _random = Random();
  List<BubbleData> _bubbles = [];
  int _bubbleCount = 5;

  /// Generates a list of random BubbleData
  void _genBubbles() {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    setState(() {
      _bubbles = List.generate(_bubbleCount, (i) {
        final size = 40.0 + _random.nextDouble() * 60.0; // random size 40-100
        final left = _random.nextDouble() * (width - size);
        final top = _random.nextDouble() * (height - size - 80); // leave space for FAB
        final isDark = _random.nextBool();
        return BubbleData(left: left, top: top, isDark: isDark, size: size);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Stack(
        children: [
          // Build bubbles from data
          ..._bubbles.map((bubble) => Positioned(
                left: bubble.left,
                top: bubble.top,
                child: Bubble(isDark: bubble.isDark, size: bubble.size),
              )),
          // Centered controls
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FloatingActionButton(
                  onPressed: _genBubbles,
                  tooltip: 'Generate Bubbles',
                  child: const Icon(Icons.bubble_chart),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Bubbles:'),
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () {
                        setState(() {
                          if (_bubbleCount > 1) _bubbleCount--;
                        });
                      },
                    ),
                    Text('$_bubbleCount'),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        setState(() {
                          if (_bubbleCount < 50) _bubbleCount++;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

