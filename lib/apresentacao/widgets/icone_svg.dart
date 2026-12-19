import 'dart:math' as math;

import 'package:flutter/widgets.dart';

class CirculoSvg {
  const CirculoSvg({
    required this.cx,
    required this.cy,
    required this.r,
    this.preenchimento,
  });

  final double cx;
  final double cy;
  final double r;
  final Color? preenchimento;
}

/// Desenha um ícone a partir dos paths SVG da referência visual.
class IconeSvg extends StatelessWidget {
  const IconeSvg({
    super.key,
    required this.paths,
    required this.viewBox,
    required this.cor,
    required this.tamanho,
    this.strokeWidth = 1.6,
    this.circulos = const [],
  });

  final List<String> paths;
  final double viewBox;
  final Color cor;
  final double tamanho;
  final double strokeWidth;
  final List<CirculoSvg> circulos;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: tamanho,
      height: tamanho,
      child: CustomPaint(
        painter: _IconePainter(
          paths: paths,
          viewBox: viewBox,
          cor: cor,
          strokeWidth: strokeWidth,
          circulos: circulos,
        ),
      ),
    );
  }
}

class _IconePainter extends CustomPainter {
  _IconePainter({
    required this.paths,
    required this.viewBox,
    required this.cor,
    required this.strokeWidth,
    required this.circulos,
  });

  final List<String> paths;
  final double viewBox;
  final Color cor;
  final double strokeWidth;
  final List<CirculoSvg> circulos;

  @override
  void paint(Canvas canvas, Size size) {
    final escala = size.width / viewBox;
    canvas.save();
    canvas.scale(escala);

    for (final c in circulos) {
      final preenchimento = c.preenchimento;
      if (preenchimento != null) {
        final p = Paint()
          ..isAntiAlias = true
          ..color = preenchimento;
        canvas.drawCircle(Offset(c.cx, c.cy), c.r, p);
      }
    }

    final traco = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true
      ..color = cor;

    for (final d in paths) {
      canvas.drawPath(parseSvgPath(d), traco);
    }
    for (final c in circulos) {
      canvas.drawCircle(Offset(c.cx, c.cy), c.r, traco);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _IconePainter old) {
    return old.cor != cor ||
        old.strokeWidth != strokeWidth ||
        old.paths != paths ||
        old.circulos != circulos ||
        old.viewBox != viewBox;
  }
}

final RegExp _tokenSvg = RegExp(
  r'[MmLlHhVvCcSsQqTtAaZz]|-?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?',
);
final RegExp _letra = RegExp(r'^[A-Za-z]$');

/// Converte um path SVG (M, L, H, V, C, A e Z, absolutos e relativos) em [Path].
Path parseSvgPath(String d) {
  final tokens = _tokenSvg.allMatches(d).map((m) => m.group(0)!).toList();
  final path = Path();
  var i = 0;
  String? cmd;
  var x = 0.0;
  var y = 0.0;
  var inicioX = 0.0;
  var inicioY = 0.0;

  double numero() => double.parse(tokens[i++]);
  double rel(double atual) => atual + numero();

  while (i < tokens.length) {
    final token = tokens[i];
    if (_letra.hasMatch(token)) {
      cmd = token;
      i++;
    }
    if (cmd == null) {
      i++;
      continue;
    }
    switch (cmd) {
      case 'M':
        x = numero();
        y = numero();
        path.moveTo(x, y);
        inicioX = x;
        inicioY = y;
        cmd = 'L';
      case 'm':
        x = rel(x);
        y = rel(y);
        path.moveTo(x, y);
        inicioX = x;
        inicioY = y;
        cmd = 'l';
      case 'L':
        x = numero();
        y = numero();
        path.lineTo(x, y);
      case 'l':
        x = rel(x);
        y = rel(y);
        path.lineTo(x, y);
      case 'H':
        x = numero();
        path.lineTo(x, y);
      case 'h':
        x = rel(x);
        path.lineTo(x, y);
      case 'V':
        y = numero();
        path.lineTo(x, y);
      case 'v':
        y = rel(y);
        path.lineTo(x, y);
      case 'C':
        final x1 = numero();
        final y1 = numero();
        final x2 = numero();
        final y2 = numero();
        x = numero();
        y = numero();
        path.cubicTo(x1, y1, x2, y2, x, y);
      case 'c':
        final x1 = rel(x);
        final y1 = rel(y);
        final x2 = rel(x);
        final y2 = rel(y);
        final nx = rel(x);
        final ny = rel(y);
        path.cubicTo(x1, y1, x2, y2, nx, ny);
        x = nx;
        y = ny;
      case 'A':
        final rx = numero();
        final ry = numero();
        final rot = numero();
        final grande = numero();
        final varre = numero();
        final nx = numero();
        final ny = numero();
        path.arcToPoint(
          Offset(nx, ny),
          radius: Radius.elliptical(rx.abs(), ry.abs()),
          rotation: rot * math.pi / 180,
          largeArc: grande != 0,
          clockwise: varre != 0,
        );
        x = nx;
        y = ny;
      case 'a':
        final rx = numero();
        final ry = numero();
        final rot = numero();
        final grande = numero();
        final varre = numero();
        final nx = rel(x);
        final ny = rel(y);
        path.arcToPoint(
          Offset(nx, ny),
          radius: Radius.elliptical(rx.abs(), ry.abs()),
          rotation: rot * math.pi / 180,
          largeArc: grande != 0,
          clockwise: varre != 0,
        );
        x = nx;
        y = ny;
      case 'Z':
      case 'z':
        path.close();
        x = inicioX;
        y = inicioY;
        cmd = null;
      default:
        i++;
    }
  }
  return path;
}
