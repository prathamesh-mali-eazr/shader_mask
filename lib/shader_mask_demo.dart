import 'package:flutter/material.dart';
import 'package:shaded_image_masj/main.dart';

class ShaderMaskDemo extends StatefulWidget {
  const ShaderMaskDemo({super.key});

  @override
  State<ShaderMaskDemo> createState() => _ShaderMaskDemoState();
}

class _ShaderMaskDemoState extends State<ShaderMaskDemo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            MaskedImage(
              image: NetworkImage(
                "https://images.unsplash.com/photo-1534271057238-c2c170a76672?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1740",
              ),
              child: Text(
                "Sunset",
                style: TextStyle(
                  fontSize: 100,
                  height: 2.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            MaskedImage(
              image: NetworkImage(
                "https://images.unsplash.com/photo-1737395147887-e1a72efea138?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1948",
                scale: -10,
              ),
              child: Text(
                "Mountains",
                style: TextStyle(fontSize: 80, fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
