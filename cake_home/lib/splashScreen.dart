import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Animationscreen extends StatefulWidget {
  const Animationscreen({super.key});

  @override
  SplashScreen createState() => SplashScreen();
}

class SplashScreen extends State<Animationscreen>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;
  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    animation = Tween(begin: 0.0, end: 1.0).animate(animationController);
    animationController.forward();
    Future.delayed(Duration(seconds: 5), () {
      if (!mounted) return;
      context.go('/homePage');
    });
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            return ScaleTransition(
              scale: animation,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: ClipOval(child: Image.asset('assets/Images/Logo.png')),
              ),
            );
          },
        ),
      ),
    );
  }
}
