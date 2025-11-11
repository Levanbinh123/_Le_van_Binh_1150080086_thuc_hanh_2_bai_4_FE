import 'package:flutter/material.dart';

class PieChartWidget extends StatelessWidget {
  final Map<String, double> data; // {category: amount}

  const PieChartWidget({required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return Center(child: Text("Chưa có dữ liệu"));
    }

    return Container(
      height: 200,
      child: CustomPaint(
        painter: _PieChartPainter(data),
        child: Center(child: Text("Tỷ lệ chi tiêu")),
      ),
    );
  }
}

class _PieChartPainter extends CustomPainter {
  final Map<String, double> data;
  final List<Color> colors = [
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.yellow,
    Colors.cyan,
  ];

  _PieChartPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    final total = data.values.fold(0.0, (sum, val) => sum + val);
    final paint = Paint()..style = PaintingStyle.fill;

    double startAngle = -90.0; // bắt đầu từ top
    int i = 0;

    final radius = size.width / 2;
    final center = Offset(size.width / 2, size.height / 2);

    data.forEach((category, value) {
      final sweepAngle = (value / total) * 360;
      paint.color = colors[i % colors.length];
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        radians(startAngle),
        radians(sweepAngle),
        true,
        paint,
      );
      startAngle += sweepAngle;
      i++;
    });
  }

  double radians(double degree) => degree * (3.1415926535897932 / 180);

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
