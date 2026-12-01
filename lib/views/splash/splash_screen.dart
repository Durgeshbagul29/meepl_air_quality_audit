import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _anim =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..forward();
  late final Animation<double> _fade = CurvedAnimation(parent: _anim, curve: Curves.easeOut);
  late final Animation<double> _scale = Tween<double>(begin: 0.8, end: 1).animate(CurvedAnimation(parent: _anim, curve: Curves.easeOutBack));

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: FadeTransition(
            opacity: _fade,
            child: ScaleTransition(
              scale: _scale,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: const BoxDecoration(color: AppColors.lightGreen, shape: BoxShape.circle),
                  padding: const EdgeInsets.all(16),
                  child: SvgPicture.asset('assets/images/meepl_logo.svg'),
                ),
                const SizedBox(height: 8),
                Text('MEEPL', style: AppTextStyles.h1.copyWith(color: AppColors.primary, letterSpacing: 4)),
                const Text('(logo placeholder)', style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                const SizedBox(height: 28),
                const Icon(Icons.air, size: 34, color: AppColors.secondary),
                const SizedBox(height: 10),
                Text('Air Quality Audit', style: AppTextStyles.h1),
                const SizedBox(height: 6),
                Text('Environmental Monitoring & Compliance', style: AppTextStyles.caption),
                const SizedBox(height: 36),
                const SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(strokeWidth: 3, color: AppColors.primary),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
