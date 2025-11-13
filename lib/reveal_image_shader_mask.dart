import 'dart:ui';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scrolling Mask Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ScrollingMaskScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ScrollingMaskScreen extends StatefulWidget {
  const ScrollingMaskScreen({Key? key}) : super(key: key);

  @override
  State<ScrollingMaskScreen> createState() => _ScrollingMaskScreenState();
}

class _ScrollingMaskScreenState extends State<ScrollingMaskScreen> {
  double _offsetX = 0.0;
  double _offsetY = 0.0;

  @override
  Widget build(BuildContext context) {
    // const imageUrl =
    //     "https://images.unsplash.com/photo-1762912302731-508b4580735f?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
    const imageUrl =
        "https://images.unsplash.com/photo-1762809675965-9c60ecb1d5d6?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw1fHx8ZW58MHx8fHx8";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scrolling Mask Effect'),
        backgroundColor: Colors.blueAccent,
      ),
      body: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _offsetX += details.delta.dx;
            _offsetY += details.delta.dy;
          });
        },
        child: Stack(
          children: [
            // Background blurred image
            Positioned.fill(
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Image.network(imageUrl, fit: BoxFit.cover),
              ),
            ),

            Positioned.fill(
              child: Container(color: Colors.black.withValues(alpha: 0.8)),
            ),
            // Info overlay
            // Clear image visible only through the circular container
            Positioned(
              top: _offsetY,
              left: _offsetX,
              child: ClipOval(
                child: SizedBox(
                  width: 400,
                  height: 400,
                  child: OverflowBox(
                    minWidth: MediaQuery.of(context).size.width,
                    maxWidth: MediaQuery.of(context).size.width,
                    minHeight: MediaQuery.of(context).size.height,
                    maxHeight: MediaQuery.of(context).size.height,
                    alignment: Alignment.topLeft,
                    child: Transform.translate(
                      offset: Offset(-_offsetX, -_offsetY),
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Drag to move the reveal window',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'X: ${_offsetX.toStringAsFixed(1)}, Y: ${_offsetY.toStringAsFixed(1)}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
