import 'package:flutter/widgets.dart';

import '../../tema/cores.dart';

/// Fundo fixo: base escura com a grade de pontos da referência.
class FundoPontos extends StatelessWidget {
  const FundoPontos({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomPaint(painter: _FundoPontosPainter(), size: Size.infinite);
  }
}

class _FundoPontosPainter extends CustomPainter {
  const _FundoPontosPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = Cores.fundo);

    final branco = Paint()
      ..isAntiAlias = true
      ..color = Cores.pontoGradeBranco;
    for (var x = 11.0; x < size.width + 11; x += 22) {
      for (var y = 11.0; y < size.height + 11; y += 22) {
        canvas.drawRect(
          Rect.fromCenter(center: Offset(x, y), width: 1, height: 1),
          branco,
        );
      }
    }

    final laranja = Paint()
      ..isAntiAlias = true
      ..color = Cores.pontoGradeLaranja;
    for (var x = 33.0; x < size.width + 33; x += 44) {
      for (var y = 33.0; y < size.height + 33; y += 44) {
        canvas.drawRect(
          Rect.fromCenter(center: Offset(x, y), width: 1, height: 1),
          laranja,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _FundoPontosPainter oldDelegate) => false;
}
