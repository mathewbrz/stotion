import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../tema/cores.dart';
import '../../tema/tema.dart';
import 'animacoes.dart';

/// Anel de progresso de 84 x 84 com o arco dourado da referência.
class AnelProgresso extends StatefulWidget {
  const AnelProgresso({
    super.key,
    required this.progresso,
    required this.percentual,
  });

  final double progresso;
  final int percentual;

  @override
  State<AnelProgresso> createState() => _AnelProgressoState();
}

class _AnelProgressoState extends State<AnelProgresso>
    with SingleTickerProviderStateMixin {
  static const Duration _atraso = Duration(milliseconds: 520);
  static const Duration _duracao = Duration(milliseconds: 600);
  static const int _atrasoMicros = 520000;
  static const int _duracaoMicros = 600000;

  late final AnimationController _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = AnimationController(
      vsync: this,
      duration: _atraso + _duracao,
    )..forward();
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduzido = movimentoReduzido(context);
    return AnimatedBuilder(
      animation: _controlador,
      builder: (context, _) {
        final double parte;
        if (reduzido || _controlador.isCompleted) {
          parte = 1;
        } else {
          final micros =
              (_controlador.value * (_atrasoMicros + _duracaoMicros)).round();
          final t =
              ((micros - _atrasoMicros) / _duracaoMicros).clamp(0.0, 1.0);
          parte = Movimento.saida.transform(t);
        }
        final progresso = widget.progresso.clamp(0.0, 1.0) * parte;
        final percentual = (widget.percentual * parte).round();
        return SizedBox(
          width: 84,
          height: 84,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _AnelPainter(progresso: progresso),
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -1),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$percentual',
                      style: estiloJakarta(
                        tamanho: 22,
                        peso: FontWeight.w500,
                        espacamento: -0.66,
                        altura: 1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '%',
                      style: estiloInter(
                        tamanho: 10,
                        peso: FontWeight.w500,
                        cor: Cores.textoTerciario,
                        altura: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AnelPainter extends CustomPainter {
  const _AnelPainter({required this.progresso});

  final double progresso;

  static const double _cx = 42;
  static const double _cy = 42;
  static const double _raio = 34;
  static final double _inicio = 128 * math.pi / 180;
  static final double _varredura = 284 * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    final centro = const Offset(_cx, _cy);
    final circulo = Rect.fromCircle(center: centro, radius: _raio);

    final trilha = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true
      ..color = Cores.anelTrilha;
    canvas.drawArc(circulo, _inicio, _varredura, false, trilha);

    final valor = progresso.clamp(0.0, 1.0);
    final sweep = _varredura * valor;
    if (sweep <= 0) return;

    final gradiente = ui.Gradient.linear(
      const Offset(0.15 * 84, 0.90 * 84),
      const Offset(0.75 * 84, 0.08 * 84),
      const [Cores.ouro1, Cores.ouro2, Cores.ouro3, Cores.ouro4],
      const [0.0, 0.45, 0.82, 1.0],
    );

    final brilho = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..shader = gradiente
      ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 2)
      ..isAntiAlias = true;
    final nitido = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..shader = gradiente
      ..isAntiAlias = true;

    canvas.drawArc(circulo, _inicio, sweep, false, brilho);
    canvas.drawArc(circulo, _inicio, sweep, false, nitido);

    final anguloFim = _inicio + sweep;
    final fim = Offset(
      _cx + _raio * math.cos(anguloFim),
      _cy + _raio * math.sin(anguloFim),
    );
    final ponto = Paint()
      ..isAntiAlias = true
      ..color = Cores.ouro4;
    final pontoBrilho = Paint()
      ..isAntiAlias = true
      ..color = Cores.ouro4
      ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 3);
    canvas.drawCircle(fim, 2.8, pontoBrilho);
    canvas.drawCircle(fim, 2.8, ponto);
  }

  @override
  bool shouldRepaint(covariant _AnelPainter oldDelegate) =>
      oldDelegate.progresso != progresso;
}
