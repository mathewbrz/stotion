import 'package:material_ui/material_ui.dart';

import '../../dados/modelos.dart';
import '../../tema/cores.dart';
import '../../tema/tema.dart';
import 'animacoes.dart';
import 'botoes.dart';
import 'icones.dart';
import 'streak_badge.dart';
import 'visualizacoes.dart';

/// Card de hábito da lista principal: compacto ou expandido conforme o período.
class HabitoCard extends StatelessWidget {
  const HabitoCard({
    super.key,
    required this.habito,
    required this.periodo,
    required this.expandido,
    required this.marcado,
    required this.diasSemana,
    required this.diasMes,
    required this.onToggleCheck,
    required this.onToggleDiaSemana,
    required this.onToggleDiaMes,
  });

  final Habito habito;
  final Periodo periodo;
  final bool expandido;
  final bool marcado;
  final Set<int> diasSemana;
  final Set<int> diasMes;
  final VoidCallback onToggleCheck;
  final ValueChanged<int> onToggleDiaSemana;
  final ValueChanged<int> onToggleDiaMes;

  @override
  Widget build(BuildContext context) {
    final extra = <Widget>[];
    if (expandido) {
      extra
        ..add(const SizedBox(height: 12))
        ..add(const ColoredBox(color: Cores.divisor, child: SizedBox(height: 1)))
        ..add(const SizedBox(height: 12));

      switch (periodo) {
        case Periodo.semana:
          extra
            ..add(VisualizacaoSemana(
              feitos: diasSemana,
              onToggle: onToggleDiaSemana,
            ))
            ..add(const SizedBox(height: 12))
            ..add(RodapeExpandido(
              destaque: '${diasSemana.length} de ${habito.totalDiasSemana}',
              resto: ' dias na semana',
            ));
        case Periodo.mes:
          extra
            ..add(VisualizacaoMes(feitos: diasMes, onToggle: onToggleDiaMes))
            ..add(const SizedBox(height: 12))
            ..add(RodapeExpandido(
              destaque: '${diasMes.length} de ${habito.totalDiasMes}',
              resto: ' dias no mês',
            ));
        case Periodo.ano:
          extra
            ..add(VisualizacaoAno(estados: habito.ano))
            ..add(const SizedBox(height: 12))
            ..add(RodapeExpandido(
              destaque:
                  '${habito.diasAnoConcluidos} de ${habito.totalDiasAno}',
              resto: ' dias concluídos',
            ));
      }
    }

    final compacto = <Widget>[];
    if (!expandido && periodo == Periodo.mes) {
      compacto
        ..add(const SizedBox(height: 11))
        ..add(FaixaMesCompacta(feitos: diasMes));
    } else if (!expandido && periodo == Periodo.ano) {
      compacto
        ..add(const SizedBox(height: 11))
        ..add(const RetangulosAnoCompacto());
    }

    return AnimatedSize(
      duration: movimentoReduzido(context)
          ? Duration.zero
          : Movimento.duracaoEstado,
      curve: Movimento.saida,
      alignment: Alignment.topCenter,
      clipBehavior: Clip.hardEdge,
      child: Container(
        decoration: BoxDecoration(
          color: Cores.superficieCard,
          borderRadius: const BorderRadius.all(Radius.circular(14)),
          border: Border.all(color: Cores.bordaCard, width: 1),
        ),
        padding: expandido
            ? const EdgeInsets.fromLTRB(14, 12, 14, 14)
            : const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _CabecalhoHabito(
              habito: habito,
              mostrarProgresso: expandido,
              marcado: marcado,
              onToggleCheck: onToggleCheck,
            ),
            if (extra.isNotEmpty)
              KeyedSubtree(
                key: ValueKey('extra-${periodo.name}'),
                child: Aparecer(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: extra,
                  ),
                ),
              ),
            if (compacto.isNotEmpty)
              KeyedSubtree(
                key: ValueKey('compacto-${periodo.name}'),
                child: Aparecer(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: compacto,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CabecalhoHabito extends StatelessWidget {
  const _CabecalhoHabito({
    required this.habito,
    required this.mostrarProgresso,
    required this.marcado,
    required this.onToggleCheck,
  });

  final Habito habito;
  final bool mostrarProgresso;
  final bool marcado;
  final VoidCallback onToggleCheck;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CaixaIconeHabito(icone: habito.icone),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                habito.nome,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: estiloJakarta(
                  tamanho: 14,
                  peso: FontWeight.w600,
                  altura: 1.25,
                  espacamento: -0.14,
                ),
              ),
              const SizedBox(height: 4),
              LinhaMeta(habito: habito),
              if (mostrarProgresso) ...[
                const SizedBox(height: 7),
                _BarraProgresso(progresso: habito.progresso),
              ],
            ],
          ),
        ),
        const SizedBox(width: 8),
        BotaoCheck(
          marcado: marcado,
          onTap: onToggleCheck,
          rotulo: marcado
              ? 'Desmarcar ${habito.nome}'
              : 'Marcar ${habito.nome}',
        ),
      ],
    );
  }
}

/// Card de hábito já concluído, exibido na seção Concluídos.
class HabitoCardConcluido extends StatelessWidget {
  const HabitoCardConcluido({
    super.key,
    required this.habito,
    required this.marcado,
    required this.onToggleCheck,
  });

  final Habito habito;
  final bool marcado;
  final VoidCallback onToggleCheck;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Cores.superficieCardConcluido,
        borderRadius: const BorderRadius.all(Radius.circular(14)),
        border: Border.all(color: Cores.bordaCardConcluido, width: 1),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Opacity(opacity: 0.48, child: CaixaIconeHabito(icone: habito.icone)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Opacity(
                  opacity: 0.48,
                  child: Text(
                    habito.nome,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: estiloJakarta(
                      tamanho: 14,
                      peso: FontWeight.w600,
                      altura: 1.25,
                      espacamento: -0.14,
                    ).copyWith(
                      decoration: TextDecoration.lineThrough,
                      decorationColor: const Color.fromRGBO(250, 250, 250, 0.2),
                      decorationThickness: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    StreakBadge(
                      valor: habito.streak,
                      opacidadeTexto: 0.48,
                      opacidadeImagem: 0.55,
                      filtroConcluido: true,
                    ),
                    const SizedBox(width: 6),
                    Opacity(
                      opacity: 0.48,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const PontoDivisor(),
                          const SizedBox(width: 6),
                          Text(
                            habito.categoria,
                            style: estiloInter(
                              tamanho: 11.5,
                              peso: FontWeight.w500,
                              cor: Cores.textoSecundario,
                              altura: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Opacity(
            opacity: 0.48,
            child: BotaoCheck(
              marcado: marcado,
              onTap: onToggleCheck,
              rotulo: marcado
                  ? 'Desmarcar ${habito.nome}'
                  : 'Marcar ${habito.nome}',
              icone: Icones.check16,
              tamanhoIcone: 14,
            ),
          ),
        ],
      ),
    );
  }
}

/// Caixa arredondada (40 x 40) com o ícone do hábito.
class CaixaIconeHabito extends StatelessWidget {
  const CaixaIconeHabito({super.key, required this.icone});

  final IconeHabito icone;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Cores.fundoIconeHabito,
        borderRadius: BorderRadius.all(Radius.circular(11)),
        border: Border.fromBorderSide(
          BorderSide(color: Cores.bordaIconeHabito, width: 1),
        ),
      ),
      child: iconeDeHabito(icone),
    );
  }
}

/// Linha com símbolo da streak, ponto separador e categoria.
class LinhaMeta extends StatelessWidget {
  const LinhaMeta({super.key, required this.habito});

  final Habito habito;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        StreakBadge(valor: habito.streak),
        const SizedBox(width: 6),
        const PontoDivisor(),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            habito.categoria,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: estiloInter(
              tamanho: 11.5,
              peso: FontWeight.w500,
              cor: Cores.textoSecundario,
              altura: 1,
            ),
          ),
        ),
      ],
    );
  }
}

class PontoDivisor extends StatelessWidget {
  const PontoDivisor({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 2,
      height: 2,
      decoration: const BoxDecoration(
        color: Cores.pontoDivisor,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _BarraProgresso extends StatelessWidget {
  const _BarraProgresso({required this.progresso});

  final double progresso;

  @override
  Widget build(BuildContext context) {
    final valor = progresso.clamp(0.0, 1.0);
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 4,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(
              color: Cores.trilha,
              borderRadius: BorderRadius.all(Radius.circular(999)),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: valor,
              child: const ColoredBox(color: Cores.textoPrincipal),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${(valor * 100).round()}%',
          style: estiloInter(
            tamanho: 10.5,
            peso: FontWeight.w600,
            cor: Cores.textoSecundario,
            altura: 1,
          ),
        ),
      ],
    );
  }
}
