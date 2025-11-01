import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/app_colors.dart';
import '../auth/login_screen.dart';

class AegisNavSplashScreen extends StatefulWidget {
  const AegisNavSplashScreen({super.key});

  @override
  State<AegisNavSplashScreen> createState() => _AegisNavSplashScreenState();
}

class _AegisNavSplashScreenState extends State<AegisNavSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );

    _fadeController.forward();
    _navigateToEntry();
  }

  Future<void> _navigateToEntry() async {
    await Future.delayed(const Duration(seconds: 4));
    if (!mounted) {
      return;
    }

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => const LoginScreen(),
        transitionsBuilder: (_, animation, __, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
          );
          return FadeTransition(opacity: curved, child: child);
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final logoSize = size.width * 0.46;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primary.withValues(alpha: 0.3),
              const Color(0xFF0B1A29),
              AppColors.backgroundDark,
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              const _NeonOrbs(),
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 24, right: 24),
                  child: Text(
                    'Initializing AegisNav...'.toUpperCase(),
                    style: GoogleFonts.orbitron(
                      fontSize: 11,
                      letterSpacing: 2,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                ),
              ),
              Center(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: logoSize,
                        height: logoSize,
                        child: _GlowingLogo(size: logoSize),
                      ),
                      const SizedBox(height: 42),
                      Text(
                        'AegisNav',
                        style: GoogleFonts.chakraPetch(
                          fontSize: 42,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5,
                          color: AppColors.primary,
                          shadows: const [
                            Shadow(
                              blurRadius: 24,
                              color: Color(0xAA2DFFFF),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Secure Your Journey',
                        style: GoogleFonts.orbitron(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.9),
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: size.height * 0.2,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    SizedBox(
                      width: size.width * 0.6,
                      height: 6,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: TweenAnimationBuilder<double>(
                          duration: const Duration(seconds: 3),
                          tween: Tween(begin: 0, end: 1),
                          builder: (context, value, _) {
                            return LinearProgressIndicator(
                              value: value,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFF00D9FF),
                              ),
                              backgroundColor:
                                  Colors.white.withValues(alpha: 0.1),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Syncing Telemetry Nodes',
                      style: GoogleFonts.orbitron(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.7),
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlowingLogo extends StatefulWidget {
  final double size;

  const _GlowingLogo({required this.size});

  @override
  State<_GlowingLogo> createState() => _GlowingLogoState();
}

class _GlowingLogoState extends State<_GlowingLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2400),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final glow = 0.25 + _controller.value * 0.55;
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: glow * 0.45),
                    blurRadius: 50 + glow * 40,
                    spreadRadius: glow * 12,
                  ),
                ],
              ),
            ),
            Transform.rotate(
              angle: math.pi / 24 * _controller.value,
              child: Container(
                width: widget.size * 0.82,
                height: widget.size * 0.82,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(widget.size * 0.18),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.12 + glow * 0.1),
                    width: 2,
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary.withValues(alpha: 0.25),
                      Colors.white.withValues(alpha: 0.08),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Image.asset(
                'logo.png',
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _NeonOrbs extends StatelessWidget {
  const _NeonOrbs();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: const [
          _Orb(position: Offset(0.2, 0.18), size: 220),
          _Orb(position: Offset(0.85, 0.28), size: 180),
          _Orb(position: Offset(0.1, 0.7), size: 240),
        ],
      ),
    );
  }
}

class _Orb extends StatelessWidget {
  final Offset position;
  final double size;

  const _Orb({required this.position, required this.size});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    return Positioned(
      left: (screenSize.width * position.dx) - size / 2,
      top: (screenSize.height * position.dy) - size / 2,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              AppColors.primary.withValues(alpha: 0.22),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }
}
