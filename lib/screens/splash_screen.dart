import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'main_navigation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<double> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _fade = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeIn));
    _slide = Tween<double>(begin: 40, end: 0).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _ctrl.forward();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainNavigation()));
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.heroGradient),
        child: SafeArea(child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            AnimatedBuilder(
              animation: _ctrl,
              builder: (_, __) => FadeTransition(opacity: _fade, child: Transform.translate(
                offset: Offset(0, _slide.value),
                child: Column(children: [
                  Container(
                    width: 100, height: 100,
                    decoration: BoxDecoration(gradient: AppTheme.greenGradient, borderRadius: BorderRadius.circular(28)),
                    child: const Center(child: Text('🔄', style: TextStyle(fontSize: 56))),
                  ),
                  const SizedBox(height: 20),
                  RichText(text: const TextSpan(children: [
                    TextSpan(text: 'Trade', style: TextStyle(fontSize: 44, fontWeight: FontWeight.w800, color: Colors.white)),
                    TextSpan(text: 'Loop', style: TextStyle(fontSize: 44, fontWeight: FontWeight.w800, color: Color(0xFF6EE7B7))),
                  ])),
                  const SizedBox(height: 8),
                  const Text('Buy. Sell. Trade Smarter.', style: TextStyle(color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 40),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    _Feature('🛍️', 'Buy'),
                    const SizedBox(width: 32),
                    _Feature('💰', 'Sell'),
                    const SizedBox(width: 32),
                    _Feature('🤝', 'Trade'),
                  ]),
                ]),
              )),
            ),
          ]),
        )),
      ),
    );
  }
}

class _Feature extends StatelessWidget {
  final String emoji, label;
  const _Feature(this.emoji, this.label);

  @override
  Widget build(BuildContext context) => Column(children: [
    Text(emoji, style: const TextStyle(fontSize: 26)),
    const SizedBox(height: 4),
    Text(label, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
  ]);
}
