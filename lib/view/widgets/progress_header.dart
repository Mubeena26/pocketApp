import 'package:flutter/material.dart';
import 'package:pocket_task_project/utils/colors.dart';

class ProgressHeader extends StatelessWidget {
  final int completed;
  final int total;

  const ProgressHeader({
    super.key,
    required this.completed,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : completed / total;

    return SizedBox(
      height: 60,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            "PocketTasks",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w600,
              color: PColors.colorFFFFFF,
            ),
          ),

          Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: 60,
              height: 65,
              child: CustomPaint(
                painter: ProgressRingPainter(progress),
                child: Center(
                  child: Text(
                    "$completed/$total",
                    style: TextStyle(
                      color: PColors.colorFFFFFF,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProgressRingPainter extends CustomPainter {
  final double progress;

  ProgressRingPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 6.0;
    final rect = Offset.zero & size;

    final backgroundPaint = Paint()
      ..color = Colors.white24
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final progressPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Colors.greenAccent, Colors.teal],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;

    canvas.drawArc(
      Rect.fromLTWH(0, 0, size.width, size.height),
      -90 * 3.1416 / 180,
      360 * 3.1416 / 180,
      false,
      backgroundPaint,
    );

    canvas.drawArc(
      Rect.fromLTWH(0, 0, size.width, size.height),
      -90 * 3.1416 / 180,
      360 * progress * 3.1416 / 180,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
