import 'package:flutter/widgets.dart';

import '../../dados/modelos.dart';
import '../../tema/cores.dart';
import 'icone_svg.dart';

class DefinicaoIcone {
  const DefinicaoIcone({
    required this.paths,
    required this.viewBox,
    required this.strokeWidth,
    this.circulos = const [],
  });

  final List<String> paths;
  final double viewBox;
  final double strokeWidth;
  final List<CirculoSvg> circulos;
}

abstract final class Icones {
  static const chevronsUpDown = DefinicaoIcone(
    paths: [
      'M4.5 2.75L8 5.75L11.5 2.75',
      'M4.5 13.25L8 10.25L11.5 13.25',
    ],
    viewBox: 16,
    strokeWidth: 1.6,
  );

  static const plus = DefinicaoIcone(
    paths: ['M7 2.5V11.5M2.5 7H11.5'],
    viewBox: 14,
    strokeWidth: 1.9,
  );

  static const sliders = DefinicaoIcone(
    paths: ['M2.5 5H13.5', 'M2.5 11H13.5'],
    viewBox: 16,
    strokeWidth: 1.4,
    circulos: [
      CirculoSvg(cx: 6, cy: 5, r: 1.6, preenchimento: Color(0xFF18181B)),
      CirculoSvg(cx: 10, cy: 11, r: 1.6, preenchimento: Color(0xFF18181B)),
    ],
  );

  static const livro = DefinicaoIcone(
    paths: [
      'M4 19.5A2.5 2.5 0 0 1 6.5 17H20'
          'M4 19.5V5.5A2.5 2.5 0 0 1 6.5 3H20V21H6.5A2.5 2.5 0 0 1 4 19.5Z',
    ],
    viewBox: 24,
    strokeWidth: 1.8,
  );

  static const codigo = DefinicaoIcone(
    paths: ['M9 18L3 12L9 6M15 6L21 12L15 18'],
    viewBox: 24,
    strokeWidth: 1.8,
  );

  static const gota = DefinicaoIcone(
    paths: ['M12 2.5C12 2.5 6 9.2 6 14a6 6 0 0 0 12 0c0-4.8-6-11.5-6-11.5Z'],
    viewBox: 24,
    strokeWidth: 1.8,
  );

  static const halter = DefinicaoIcone(
    paths: [
      'M6.5 6.5V17.5M17.5 6.5V17.5M4 9V15M20 9V15M6.5 12H17.5',
    ],
    viewBox: 24,
    strokeWidth: 1.8,
  );

  /// Botão de expandir: setas para cima e para baixo, afastando-se do centro.
  static const expandir = DefinicaoIcone(
    paths: [
      'M4.5 6.25L8 2.5L11.5 6.25',
      'M4.5 9.75L8 13.5L11.5 9.75',
    ],
    viewBox: 16,
    strokeWidth: 1.6,
  );

  /// Botão de recolher: setas para cima e para baixo, aproximando-se do centro.
  static const recolher = DefinicaoIcone(
    paths: [
      'M4.5 2.5L8 6.25L11.5 2.5',
      'M4.5 13.5L8 9.75L11.5 13.5',
    ],
    viewBox: 16,
    strokeWidth: 1.6,
  );

  static const check16 = DefinicaoIcone(
    paths: ['M3.5 8.5L6.5 11.5L12.5 4.5'],
    viewBox: 16,
    strokeWidth: 1.5,
  );

  static const check24 = DefinicaoIcone(
    paths: ['M20 6 9 17l-5-5'],
    viewBox: 24,
    strokeWidth: 1.5,
  );

  static const chevronDown = DefinicaoIcone(
    paths: ['M4 6L8 10L12 6'],
    viewBox: 16,
    strokeWidth: 1.5,
  );

  static DefinicaoIcone deHabito(IconeHabito icone) {
    return switch (icone) {
      IconeHabito.livro => livro,
      IconeHabito.codigo => codigo,
      IconeHabito.gota => gota,
      IconeHabito.halter => halter,
    };
  }
}

/// Ícone colorido a partir de uma definição SVG.
class Icone extends StatelessWidget {
  const Icone(
    this.definicao, {
    super.key,
    required this.cor,
    required this.tamanho,
  });

  final DefinicaoIcone definicao;
  final Color cor;
  final double tamanho;

  @override
  Widget build(BuildContext context) {
    return IconeSvg(
      paths: definicao.paths,
      viewBox: definicao.viewBox,
      strokeWidth: definicao.strokeWidth,
      cor: cor,
      tamanho: tamanho,
      circulos: definicao.circulos,
    );
  }
}

Icone iconeDeHabito(IconeHabito icone, {double tamanho = 18}) {
  return Icone(
    Icones.deHabito(icone),
    cor: Cores.iconeHabito,
    tamanho: tamanho,
  );
}
