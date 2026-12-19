import 'package:material_ui/material_ui.dart';

import '../../tema/cores.dart';
import '../../tema/tema.dart';

const List<double> _matrizConcluido = [
  1.17, 0, 0, 0, -34.4,
  0, 1.17, 0, 0, -34.4,
  0, 0, 1.17, 0, -34.4,
  0, 0, 0, 1, 0,
];

/// Símbolo da streak + número, como nos cards da referência.
class StreakBadge extends StatelessWidget {
  const StreakBadge({
    super.key,
    required this.valor,
    this.opacidadeTexto = 1,
    this.opacidadeImagem = 1,
    this.filtroConcluido = false,
  });

  final int valor;
  final double opacidadeTexto;
  final double opacidadeImagem;
  final bool filtroConcluido;

  @override
  Widget build(BuildContext context) {
    final aceso = valor > 0;
    Widget imagem = Image.asset(
      aceso ? 'assets/streak/streak-acesa.png' : 'assets/streak/streak-apagada.png',
      width: 22,
      height: 22,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
    );
    if (filtroConcluido) {
      imagem = ColorFiltered(
        colorFilter: const ColorFilter.matrix(_matrizConcluido),
        child: imagem,
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Mesmas margens negativas do export: a imagem de 22 px ocupa 15 x 14.
        SizedBox(
          width: 15,
          height: 14,
          child: OverflowBox(
            alignment: Alignment.centerLeft,
            minWidth: 22,
            maxWidth: 22,
            minHeight: 22,
            maxHeight: 22,
            child: Transform.translate(
              offset: const Offset(-4, -1),
              child: Opacity(opacity: opacidadeImagem, child: imagem),
            ),
          ),
        ),
        const SizedBox(width: 1),
        Opacity(
          opacity: opacidadeTexto,
          child: Text(
            '$valor',
            style: estiloInter(
              tamanho: 11.5,
              peso: aceso ? FontWeight.w600 : FontWeight.w500,
              cor: aceso ? Cores.textoStreakAcesa : Cores.textoStreakApagada,
              altura: 1,
            ),
          ),
        ),
      ],
    );
  }
}
