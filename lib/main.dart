// Group 3
// 22k-4482 Muhammad Ahmed 
// 22k-4367 Ayan Hasan 
// 22k-4376 Khubaib Ahmed

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AnimationDemoPage(),
    );
  }
}

class AnimationDemoPage extends StatelessWidget {
  const AnimationDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Implicit & Explicit Animations")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          Expanded(child: ExplicitAnimationWidget()),
          Divider(),
          Expanded(child: ImplicitAnimationWidget()),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////
// EXPLICIT ANIMATION (Fade-in Logo)
//////////////////////////////////////////////

class ExplicitAnimationWidget extends StatefulWidget {
  const ExplicitAnimationWidget({super.key});

  @override
  State<ExplicitAnimationWidget> createState() =>
      _ExplicitAnimationWidgetState();
}

class _ExplicitAnimationWidgetState extends State<ExplicitAnimationWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);

    _controller.forward(); // start animation
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Explicit Animation (Fade In Logo)",
            style: TextStyle(fontSize: 16)),
        const SizedBox(height: 20),
        FadeTransition(
          opacity: _animation,
          child: const FlutterLogo(size: 100),
        ),
      ],
    );
  }
}

//////////////////////////////////////////////
// IMPLICIT ANIMATION (AnimatedContainer + Logo Size)
//////////////////////////////////////////////

class ImplicitAnimationWidget extends StatefulWidget {
  const ImplicitAnimationWidget({super.key});

  @override
  State<ImplicitAnimationWidget> createState() =>
      _ImplicitAnimationWidgetState();
}

class _ImplicitAnimationWidgetState extends State<ImplicitAnimationWidget> {
  bool _expanded = false;

  void _toggle() {
    setState(() {
      _expanded = !_expanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Implicit Animation (Logo Size)",
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 20),

        // 👇 Fixed space so text doesn't move
        SizedBox(
          height: 220,
          child: Center(
            child: GestureDetector(
              onTap: _toggle,
              child: AnimatedContainer(
                duration: const Duration(seconds: 1),
                curve: Curves.easeInOut,
                width: _expanded ? 200 : 100,
                height: _expanded ? 200 : 100,
                alignment: Alignment.center,

                // 👇 Logo grows too
                child: FlutterLogo(
                  size: _expanded ? 200 : 100,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}