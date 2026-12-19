import 'package:material_ui/material_ui.dart';

import '../../tema/cores.dart';
import '../../tema/tema.dart';
import 'icones.dart';
import 'toque.dart';

/// Quadrado de check (28 x 28) dos cards.
class BotaoCheck extends StatelessWidget {
  const BotaoCheck({
    super.key,
    required this.marcado,
    required this.onTap,
    this.rotulo,
    this.icone = Icones.check24,
    this.tamanhoIcone = 13,
  });

  final bool marcado;
  final VoidCallback onTap;
  final String? rotulo;
  final DefinicaoIcone icone;
  final double tamanhoIcone;

  @override
  Widget build(BuildContext context) {
    return Toque(
      rotulo: rotulo,
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: marcado ? Cores.textoPrincipal : Cores.fundoBotaoCheck,
          borderRadius: const BorderRadius.all(Radius.circular(9)),
          border: Border.all(
            color: marcado ? Cores.textoPrincipal : Cores.bordaBotaoCheck,
            width: 1,
          ),
        ),
        child: Icone(
          icone,
          cor: marcado ? Cores.fundo : Cores.iconeBotaoCheck,
          tamanho: tamanhoIcone,
        ),
      ),
    );
  }
}

/// Botão de expandir/recolher o card: `<>` fecha e `><` abre.
class BotaoExpandir extends StatelessWidget {
  const BotaoExpandir({
    super.key,
    required this.expandido,
    required this.onTap,
    this.rotulo,
  });

  final bool expandido;
  final VoidCallback onTap;
  final String? rotulo;

  @override
  Widget build(BuildContext context) {
    return Toque(
      rotulo: rotulo ?? (expandido ? 'Recolher card' : 'Expandir card'),
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: Cores.fundoBotaoCheck,
          borderRadius: BorderRadius.all(Radius.circular(9)),
          border: Border.fromBorderSide(
            BorderSide(color: Cores.bordaBotaoCheck, width: 1),
          ),
        ),
        child: Icone(
          expandido ? Icones.recolher : Icones.expandir,
          cor: expandido ? Cores.textoPrincipal : Cores.textoSecundario,
          tamanho: 14,
        ),
      ),
    );
  }
}

/// Botão de ícone redondo do topo (34 x 34).
class BotaoIcone extends StatelessWidget {
  const BotaoIcone({
    super.key,
    required this.icone,
    required this.onTap,
    this.rotulo,
    this.tamanho = 34,
    this.tamanhoIcone = 16,
    this.redondo = true,
  });

  final DefinicaoIcone icone;
  final VoidCallback onTap;
  final String? rotulo;
  final double tamanho;
  final double tamanhoIcone;
  final bool redondo;

  @override
  Widget build(BuildContext context) {
    return Toque(
      rotulo: rotulo,
      onTap: onTap,
      child: Container(
        width: tamanho,
        height: tamanho,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: redondo ? Cores.fundoBotaoIcone : Cores.superficieCard,
          shape: redondo ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: redondo
              ? null
              : const BorderRadius.all(Radius.circular(8)),
          border: Border.all(
            color: redondo ? Cores.bordaBotaoIcone : Cores.bordaCard,
            width: 1,
          ),
        ),
        child: Icone(icone, cor: Cores.icone, tamanho: tamanhoIcone),
      ),
    );
  }
}

/// Botão "Novo" do cabeçalho: pílula clara com `+`.
class BotaoNovo extends StatelessWidget {
  const BotaoNovo({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Toque(
      rotulo: 'Novo',
      onTap: onTap ?? () {},
      child: Container(
        height: 34,
        padding: const EdgeInsets.only(left: 11, right: 14),
        decoration: BoxDecoration(
          color: Cores.textoPrincipal,
          borderRadius: const BorderRadius.all(Radius.circular(999)),
          border: Border.all(
            color: const Color.fromRGBO(255, 255, 255, 0.9),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icone(Icones.plus, cor: Cores.fundo, tamanho: 13),
            const SizedBox(width: 5),
            Text(
              'Novo',
              style: estiloInter(
                tamanho: 13,
                peso: FontWeight.w600,
                cor: Cores.fundo,
                espacamento: -0.13,
                altura: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
