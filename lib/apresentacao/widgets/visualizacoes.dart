import 'package:material_ui/material_ui.dart';

import '../../dados/dados_exemplo.dart';
import '../../dados/modelos.dart';
import '../../tema/cores.dart';
import '../../tema/tema.dart';
import 'animacoes.dart';
import 'toque.dart';

const List<String> _nomesDiasSemana = [
  'Seg',
  'Ter',
  'Qua',
  'Qui',
  'Sex',
  'Sáb',
  'Dom',
];
const List<int> _diasSemana = [14, 15, 16, 17, 18, 19, 20];
const List<String> _iniciaisDiasSemana = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];
const List<String> _mesesAbreviados = ['Jan', 'Mar', 'Mai', 'Jul', 'Set', 'Nov'];

/// Semana expandida: 7 colunas (Seg a Dom) com o quadrado de cada dia.
class VisualizacaoSemana extends StatelessWidget {
  const VisualizacaoSemana({
    super.key,
    required this.feitos,
    required this.onToggle,
  });

  final Set<int> feitos;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < _diasSemana.length; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          Expanded(
            child: _DiaSemana(
              nome: _nomesDiasSemana[i],
              dia: _diasSemana[i],
              feito: feitos.contains(_diasSemana[i]),
              hoje: _diasSemana[i] == hojeDia,
              futuro: _diasSemana[i] > hojeDia,
              onTap: _diasSemana[i] <= hojeDia
                  ? () => onToggle(_diasSemana[i])
                  : null,
            ),
          ),
        ],
      ],
    );
  }
}

class _DiaSemana extends StatelessWidget {
  const _DiaSemana({
    required this.nome,
    required this.dia,
    required this.feito,
    required this.hoje,
    required this.futuro,
    required this.onTap,
  });

  final String nome;
  final int dia;
  final bool feito;
  final bool hoje;
  final bool futuro;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    Color fundo;
    Color borda;
    double larguraBorda;
    Color texto;

    if (futuro) {
      fundo = Cores.semanaFuturoFundo;
      borda = Cores.semanaFuturoBorda;
      larguraBorda = 1;
      texto = Cores.semanaFuturoTexto;
    } else if (feito) {
      fundo = Cores.textoPrincipal;
      borda = Cores.textoPrincipal;
      larguraBorda = 1;
      texto = Cores.fundo;
    } else if (hoje) {
      fundo = Cores.fundo;
      borda = Cores.textoPrincipal;
      larguraBorda = 1.5;
      texto = Cores.textoPrincipal;
    } else {
      fundo = Cores.fundoBotaoCheck;
      borda = Cores.bordaCabecalho;
      larguraBorda = 1;
      texto = Cores.iconeBotaoCheck;
    }

    return Column(
      children: [
        Text(
          nome,
          style: estiloInter(
            tamanho: 10.5,
            peso: hoje ? FontWeight.w600 : FontWeight.w500,
            cor: hoje ? Cores.textoPrincipal : Cores.textoTerciario,
            altura: 1,
          ),
        ),
        const SizedBox(height: 6),
        Toque(
          rotulo: '$nome $dia${feito ? ', concluído' : ', não concluído'}',
          onTap: onTap,
          child: AnimatedContainer(
            duration: Movimento.duracaoEstado,
            curve: Movimento.saida,
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: fundo,
              borderRadius: const BorderRadius.all(Radius.circular(9)),
              border: Border.all(color: borda, width: larguraBorda),
            ),
            child: Text(
              '$dia',
              style: estiloJakarta(
                tamanho: 11,
                peso: FontWeight.w600,
                cor: texto,
                altura: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Mês expandido: título, iniciais dos dias e calendário de 31 dias.
class VisualizacaoMes extends StatelessWidget {
  const VisualizacaoMes({
    super.key,
    required this.feitos,
    required this.onToggle,
  });

  final Set<int> feitos;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Dezembro 2026',
          style: estiloJakarta(
            tamanho: 11.5,
            peso: FontWeight.w600,
            cor: Cores.iconeHabito,
            altura: 1,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            for (var i = 0; i < _iniciaisDiasSemana.length; i++) ...[
              if (i > 0) const SizedBox(width: 6),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(
                    _iniciaisDiasSemana[i],
                    textAlign: TextAlign.center,
                    style: estiloInter(
                      tamanho: 10,
                      peso: FontWeight.w500,
                      cor: Cores.textoTerciario,
                      altura: 1,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            const colunas = 7;
            const gap = 6.0;
            const totalCelulas = 32; // 1 espaço vazio + dias 1 a 31
            final celula = (constraints.maxWidth - gap * (colunas - 1)) / colunas;
            final linhas = (totalCelulas / colunas).ceil();
            final altura = linhas * celula + (linhas - 1) * gap;

            final celulas = <Widget?>[
              null,
              for (var d = 1; d <= 31; d++)
                _CelulaMes(
                  dia: d,
                  feito: feitos.contains(d),
                  hoje: d == hojeDia,
                  futuro: d > hojeDia,
                  onTap: d <= hojeDia ? () => onToggle(d) : null,
                ),
            ];

            return SizedBox(
              height: altura,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _LinhaMesPainter(
                        celula: celula,
                        gap: gap,
                        colunas: colunas,
                        totalCelulas: totalCelulas,
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      for (var r = 0; r < linhas; r++) ...[
                        if (r > 0) const SizedBox(height: gap),
                        Row(
                          children: [
                            for (var c = 0; c < colunas; c++) ...[
                              if (c > 0) const SizedBox(width: gap),
                              SizedBox(
                                width: celula,
                                height: celula,
                                child: (r * colunas + c) < celulas.length
                                    ? (celulas[r * colunas + c] ??
                                        const SizedBox.shrink())
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _CelulaMes extends StatelessWidget {
  const _CelulaMes({
    required this.dia,
    required this.feito,
    required this.hoje,
    required this.futuro,
    required this.onTap,
  });

  final int dia;
  final bool feito;
  final bool hoje;
  final bool futuro;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    Color fundo;
    Color borda;
    double larguraBorda;
    Color texto;

    if (feito) {
      fundo = Cores.textoPrincipal;
      borda = Cores.textoPrincipal;
      larguraBorda = 1;
      texto = Cores.fundo;
    } else if (futuro) {
      fundo = Cores.mesCelulaFuturoFundo;
      borda = Cores.mesCelulaFuturoBorda;
      larguraBorda = 1;
      texto = Cores.semanaFuturoTexto;
    } else if (hoje) {
      fundo = Cores.fundo;
      borda = Cores.textoPrincipal;
      larguraBorda = 1.5;
      texto = Cores.textoPrincipal;
    } else {
      fundo = Cores.mesCelulaFundo;
      borda = Cores.bordaIconeHabito;
      larguraBorda = 1;
      texto = Cores.textoTerciario;
    }

    return Toque(
      rotulo: '$dia de dezembro${feito ? ', concluído' : ''}',
      onTap: onTap,
      child: AnimatedContainer(
        duration: Movimento.duracaoEstado,
        curve: Movimento.saida,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: fundo,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          border: Border.all(color: borda, width: larguraBorda),
        ),
        child: Text(
          '$dia',
          style: estiloJakarta(
            tamanho: 11.5,
            peso: FontWeight.w600,
            cor: texto,
            altura: 1,
          ),
        ),
      ),
    );
  }
}

/// Linha fraca que conecta os dias do mês em ordem de leitura (zigue-zague).
class _LinhaMesPainter extends CustomPainter {
  const _LinhaMesPainter({
    required this.celula,
    required this.gap,
    required this.colunas,
    required this.totalCelulas,
  });

  final double celula;
  final double gap;
  final int colunas;
  final int totalCelulas;

  @override
  void paint(Canvas canvas, Size size) {
    final passo = celula + gap;
    final pontos = <Offset>[];

    for (var r = 0; r * colunas < totalCelulas; r++) {
      final inicio = r * colunas;
      final fim = (inicio + colunas).clamp(0, totalCelulas);
      final validos = <int>[
        for (var i = inicio; i < fim; i++)
          if (i != 0) i, // a primeira célula é o espaço vazio
      ];
      if (r.isOdd) {
        final invertidos = validos.reversed.toList();
        validos
          ..clear()
          ..addAll(invertidos);
      }
      for (final i in validos) {
        final c = i % colunas;
        pontos.add(Offset(c * passo + celula / 2, r * passo + celula / 2));
      }
    }
    if (pontos.length < 2) return;

    final caminho = Path()..moveTo(pontos.first.dx, pontos.first.dy);
    for (final p in pontos.skip(1)) {
      caminho.lineTo(p.dx, p.dy);
    }
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true
      ..color = Cores.linhaConexaoMes;
    canvas.drawPath(caminho, paint);
  }

  @override
  bool shouldRepaint(covariant _LinhaMesPainter oldDelegate) =>
      oldDelegate.celula != celula || oldDelegate.totalCelulas != totalCelulas;
}

/// Ano expandido: título, mapa de calor de 365 dias e meses abreviados.
class VisualizacaoAno extends StatelessWidget {
  const VisualizacaoAno({super.key, required this.estados});

  final List<EstadoDiaAno> estados;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '2026',
          style: estiloJakarta(
            tamanho: 11.5,
            peso: FontWeight.w600,
            cor: Cores.iconeHabito,
            altura: 1,
          ),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            const colunas = 53;
            const linhas = 7;
            const gap = 2.0;
            final celula = (constraints.maxWidth - gap * (colunas - 1)) / colunas;
            final altura = linhas * celula + (linhas - 1) * gap;
            return SizedBox(
              height: altura,
              child: CustomPaint(
                painter: _MapaAnoPainter(
                  estados: estados,
                  celula: celula,
                  gap: gap,
                  colunas: colunas,
                  linhas: linhas,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final mes in _mesesAbreviados)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 1),
                child: Text(
                  mes,
                  style: estiloInter(
                    tamanho: 9.5,
                    peso: FontWeight.w500,
                    cor: Cores.textoTerciario,
                    altura: 1,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _MapaAnoPainter extends CustomPainter {
  const _MapaAnoPainter({
    required this.estados,
    required this.celula,
    required this.gap,
    required this.colunas,
    required this.linhas,
  });

  final List<EstadoDiaAno> estados;
  final double celula;
  final double gap;
  final int colunas;
  final int linhas;

  @override
  void paint(Canvas canvas, Size size) {
    final passo = celula + gap;

    // Linha de conexão fraca atrás das células.
    final pontos = <Offset>[];
    for (var c = 0; c < colunas; c++) {
      final validos = <int>[
        for (var l = 0; l < linhas; l++)
          if (c * linhas + l < estados.length) l,
      ];
      if (c.isOdd) {
        final invertidos = validos.reversed.toList();
        validos
          ..clear()
          ..addAll(invertidos);
      }
      for (final l in validos) {
        pontos.add(Offset(c * passo + celula / 2, l * passo + celula / 2));
      }
    }
    if (pontos.length >= 2) {
      final caminho = Path()..moveTo(pontos.first.dx, pontos.first.dy);
      for (final p in pontos.skip(1)) {
        caminho.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(
        caminho,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.75
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..isAntiAlias = true
          ..color = Cores.linhaConexaoAno,
      );
    }

    final raio = const Radius.circular(1);
    for (var c = 0; c < colunas; c++) {
      for (var l = 0; l < linhas; l++) {
        final idx = c * linhas + l;
        if (idx >= estados.length) continue;
        final cor = switch (estados[idx]) {
          EstadoDiaAno.feito => Cores.textoPrincipal,
          EstadoDiaAno.parcial => Cores.anoParcial,
          EstadoDiaAno.futuro => Cores.anoFuturo,
          EstadoDiaAno.nenhum => Cores.anoMiss,
        };
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(c * passo, l * passo, celula, celula),
            raio,
          ),
          Paint()
            ..isAntiAlias = true
            ..color = cor,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _MapaAnoPainter oldDelegate) =>
      oldDelegate.estados != estados ||
      oldDelegate.celula != celula ||
      oldDelegate.colunas != colunas;
}

/// Mês compacto: faixa com os 31 quadradinhos.
class FaixaMesCompacta extends StatelessWidget {
  const FaixaMesCompacta({super.key, required this.feitos});

  final Set<int> feitos;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const total = 31;
        const gap = 2.0;
        final lado = (constraints.maxWidth - gap * (total - 1)) / total;
        return Row(
          children: [
            for (var d = 1; d <= total; d++) ...[
              if (d > 1) const SizedBox(width: gap),
              Container(
                width: lado,
                height: lado,
                decoration: BoxDecoration(
                  color: d > hojeDia
                      ? Cores.quadradoMesFuturo
                      : feitos.contains(d)
                          ? Cores.textoPrincipal
                          : Cores.quadradoMesFundo,
                  borderRadius: const BorderRadius.all(Radius.circular(2)),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Ano compacto: 12 retângulos com intensidade por mês.
class RetangulosAnoCompacto extends StatelessWidget {
  const RetangulosAnoCompacto({super.key, this.niveis = niveisAnoExemplo});

  final List<int> niveis;

  Color _cor(int nivel) {
    return switch (nivel) {
      1 => Cores.retanguloAnoLvl1,
      2 => Cores.retanguloAnoLvl2,
      3 => Cores.retanguloAnoLvl3,
      4 => Cores.textoPrincipal,
      _ => Cores.retanguloAnoFundo,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < niveis.length; i++) ...[
          if (i > 0) const SizedBox(width: 4),
          Expanded(
            child: Container(
              height: 12,
              decoration: BoxDecoration(
                color: _cor(niveis[i]),
                borderRadius: const BorderRadius.all(Radius.circular(3)),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Rodapé dos cards expandidos: "**13 de 31** dias no mês".
class RodapeExpandido extends StatelessWidget {
  const RodapeExpandido({
    super.key,
    required this.destaque,
    required this.resto,
  });

  final String destaque;
  final String resto;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: destaque,
              style: estiloInter(
                tamanho: 11,
                peso: FontWeight.w600,
                cor: Cores.iconeHabito,
              ),
            ),
            TextSpan(
              text: resto,
              style: estiloInter(tamanho: 11, cor: Cores.textoTerciario),
            ),
          ],
        ),
      ),
    );
  }
}
