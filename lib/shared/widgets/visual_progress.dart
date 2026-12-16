import 'dart:math';

import 'package:flutter/material.dart';

class VisualProgress extends StatelessWidget {

  final double porcentaje; 

  const new({super.key, required this.porcentaje});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      height: 140,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 1. El dibujo del anillo y el progreso
          CustomPaint(
            size: const Size(150, 150),
            painter: _ProgresoPainter(porcentaje: porcentaje),
          ),
          // 2. El texto del porcentaje en el centro
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '${(porcentaje * 100).toInt()}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Text(
                '%',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProgresoPainter extends CustomPainter {
  final double porcentaje;

  _ProgresoPainter({required this.porcentaje});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const double grosorFondo = 18.0;
    const double grosorProgreso = 12.0;
    
    // Radio calculado para que el anillo quede dentro del contenedor
    final radius = (size.width - grosorFondo) / 2;

    // 1. Anillo exterior blanco (fondo)
    final paintFondo = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = grosorFondo;

    canvas.drawCircle(center, radius, paintFondo);

    // 2. Arco de progreso verde lima (desplazado ligeramente hacia el borde interior)
    final radiusProgreso = radius - (grosorFondo - grosorProgreso) / 2;
    const double startAngle = -pi / 2; // Empieza arriba (12 en punto)
    final double sweepAngle = 2 * pi * porcentaje;

    final paintProgreso = Paint()
      ..color = const Color(0xFFC5DC78) // Color verde lima de la imagen
      ..style = PaintingStyle.stroke
      ..strokeWidth = grosorProgreso
      ..strokeCap = StrokeCap.round; // Puntas redondeadas

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radiusProgreso),
      startAngle,
      sweepAngle,
      false,
      paintProgreso,
    );

    // 3. Indicador circular en la punta final del progreso
    final endAngle = startAngle + sweepAngle;
    final tipCenter = Offset(
      center.dx + radiusProgreso * cos(endAngle),
      center.dy + radiusProgreso * sin(endAngle),
    );

    // Sombra suave detrás del indicador
    canvas.drawCircle(
      tipCenter,
      grosorProgreso * 0.75,
      Paint()
        ..color = Colors.black.withOpacity(0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );

    // Relleno verde del indicador
    canvas.drawCircle(
      tipCenter,
      grosorProgreso * 0.65,
      Paint()..color = const Color(0xFFC5DC78),
    );

    // Borde translúcido / brillo estilo cristal alrededor de la punta
    canvas.drawCircle(
      tipCenter,
      grosorProgreso * 0.72,
      Paint()
        ..color = Colors.white.withOpacity(0.6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );
  }

  @override
  bool shouldRepaint(covariant _ProgresoPainter oldDelegate) {
    return oldDelegate.porcentaje != porcentaje;
  }
}
