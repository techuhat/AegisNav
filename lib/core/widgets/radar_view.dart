import 'dart:math' as math;

import 'package:flutter/material.dart';

class RadarContact {
  final double distanceRatio; // 0 -> center, 1 -> edge
  final double bearingDegrees; // 0 -> north, clockwise
  final bool critical;
  final double signalStrength; // 0..1 for pulse intensity

  const RadarContact({
    required this.distanceRatio,
    required this.bearingDegrees,
    this.critical = false,
    this.signalStrength = 0.6,
  });
}

class RadarView extends StatefulWidget {
  final double size;
  final List<RadarContact> contacts;

  const RadarView({
    super.key,
    this.size = 240,
    this.contacts = const [
      RadarContact(distanceRatio: 0.18, bearingDegrees: 12, critical: true, signalStrength: 0.9),
      RadarContact(distanceRatio: 0.42, bearingDegrees: 128, signalStrength: 0.55),
      RadarContact(distanceRatio: 0.63, bearingDegrees: 205, signalStrength: 0.4),
      RadarContact(distanceRatio: 0.75, bearingDegrees: 300, signalStrength: 0.7),
    ],
  });

  @override
  State<RadarView> createState() => _RadarViewState();
}

class _RadarViewState extends State<RadarView>
    with TickerProviderStateMixin {
  late final AnimationController _sweepController;
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _sweepController = AnimationController(
      duration: const Duration(milliseconds: 2600),
      vsync: this,
    )..repeat();

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _sweepController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _sweepController,
          _pulseController,
        ]),
        builder: (context, _) {
          return CustomPaint(
            painter: _RadarPainter(
              sweepValue: _sweepController.value,
              pulseValue: _pulseController.value,
              contacts: widget.contacts,
              isDark: Theme.of(context).brightness == Brightness.dark,
            ),
            child: Center(
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: const Color(0xFF00E0FF),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00E0FF).withValues(alpha: 0.6),
                      blurRadius: 18,
                      spreadRadius: 4,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  final double sweepValue;
  final double pulseValue;
  final List<RadarContact> contacts;
  final bool isDark;

  _RadarPainter({
    required this.sweepValue,
    required this.pulseValue,
    required this.contacts,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;
    final baseTint = isDark ? Colors.cyanAccent : Colors.cyan;

    final bgPaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = baseTint.withValues(alpha: 0.15)
      ..strokeWidth = 1.2;

    for (final factor in [0.35, 0.65, 0.95]) {
      canvas.drawCircle(center, radius * factor, bgPaint);
    }

    canvas.drawLine(
      Offset(center.dx - radius, center.dy),
      Offset(center.dx + radius, center.dy),
      bgPaint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - radius),
      Offset(center.dx, center.dy + radius),
      bgPaint,
    );

    final sweepAngle = sweepValue * 2 * math.pi;
    final sweepPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.cyanAccent.withValues(alpha: 0.25),
          Colors.cyanAccent.withValues(alpha: 0.0),
        ],
        stops: const [0.0, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.fill;

    final sweepPath = Path()
      ..moveTo(center.dx, center.dy)
      ..arcTo(
        Rect.fromCircle(center: center, radius: radius),
        sweepAngle - 0.12,
        0.24,
        false,
      )
      ..close();
    canvas.drawPath(sweepPath, sweepPaint);

    final linePaint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: 0.4)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    final lineEnd = Offset(
      center.dx + radius * math.cos(sweepAngle),
      center.dy + radius * math.sin(sweepAngle),
    );
    canvas.drawLine(center, lineEnd, linePaint);

    for (final contact in contacts) {
      final angle = contact.bearingDegrees * math.pi / 180;
      final distance = radius * contact.distanceRatio;
      final position = Offset(
        center.dx + distance * math.cos(angle),
        center.dy + distance * math.sin(angle),
      );

      final pulseScale = 0.7 + 0.3 * math.sin(pulseValue * 2 * math.pi);
      final dotColor = contact.critical ? Colors.redAccent : Colors.cyanAccent;

      final glowPaint = Paint()
        ..color = dotColor.withValues(alpha: 0.18)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(position, 18 * pulseScale, glowPaint);

      final dotPaint = Paint()
        ..color = dotColor
        ..style = PaintingStyle.fill;
      canvas.drawCircle(position, 5, dotPaint);

      final textPainter = TextPainter(
        text: TextSpan(
          text: '${(contact.signalStrength * 100).toInt()}%',
          style: TextStyle(
            color: Colors.cyanAccent.withValues(alpha: 0.8),
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      textPainter.paint(canvas, position + const Offset(-12, 14));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
