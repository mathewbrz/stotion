import 'package:material_ui/material_ui.dart';

import '../dados/dados_exemplo.dart';
import '../dados/modelos.dart';
import '../tema/cores.dart';
import '../tema/tema.dart';
import 'widgets/anel_progresso.dart';
import 'widgets/botoes.dart';
import 'widgets/fundo_pontos.dart';
import 'widgets/habito_card.dart';
import 'widgets/icones.dart';
import 'widgets/toque.dart';

/// Tela principal Hábitos, fiel ao export do Stitch (docs/design).
class HomeTela extends StatefulWidget {
  const HomeTela({super.key});

  @override
  State<HomeTela> createState() => _HomeTelaState();
}

class _HomeTelaState extends State<HomeTela> {
  final List<Habito> _habitos = habitosExemplo();

  Periodo _periodo = Periodo.semana;
  String _filtro = 'Todos';
  bool _concluidosAbertos = true;

  late final Map<String, bool> _checks;
  late final Map<String, bool> _expandidos;
  late final Map<String, Set<int>> _diasSemana;
  late final Map<String, Set<int>> _diasMes;

  @override
  void initState() {
    super.initState();
    _checks = {for (final h in _habitos) h.id: h.concluido};
    _expandidos = {for (final h in _habitos) h.id: false};
    _diasSemana = {
      for (final h in _habitos) h.id: {...h.diasSemanaFeitos},
    };
    _diasMes = {for (final h in _habitos) h.id: {...h.diasMesFeitos}};
  }

  List<Habito> get _principais =>
      _habitos.where((h) => !h.concluido).toList(growable: false);

  List<Habito> get _concluidos =>
      _habitos.where((h) => h.concluido).toList(growable: false);

  void _alternarDia(Map<String, Set<int>> mapa, String id, int dia) {
    setState(() {
      final dias = mapa[id]!;
      if (!dias.remove(dia)) dias.add(dia);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Cores.fundo,
      body: Stack(
        children: [
          const Positioned.fill(child: FundoPontos()),
          SafeArea(
            child: SingleChildScrollView(
              child: Container(
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Cores.bordaCabecalho, width: 1),
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _construirTopo(),
                    const SizedBox(height: 18),
                    _construirSemana(),
                    const SizedBox(height: 18),
                    _construirProgresso(),
                    const SizedBox(height: 18),
                    _construirPeriodo(),
                    const SizedBox(height: 10),
                    _construirFiltros(),
                    const SizedBox(height: 18),
                    _construirLista(),
                    const SizedBox(height: 20),
                    _construirConcluidos(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirTopo() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dataPorExtenso,
                style: estiloInter(
                  tamanho: 12,
                  peso: FontWeight.w500,
                  cor: Cores.textoSecundario,
                  espacamento: 0.12,
                ),
              ),
              const SizedBox(height: 4),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: saudacao,
                      style: estiloJakarta(
                        tamanho: 22,
                        peso: FontWeight.w500,
                        cor: Cores.textoSecundario,
                        altura: 1.2,
                        espacamento: -0.44,
                      ),
                    ),
                    TextSpan(
                      text: ' $nomeUsuario',
                      style: estiloJakarta(
                        tamanho: 22,
                        peso: FontWeight.w700,
                        cor: Cores.textoPrincipal,
                        altura: 1.2,
                        espacamento: -0.44,
                      ),
                    ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            BotaoIcone(
              icone: Icones.chevronsUpDown,
              onTap: () {},
              rotulo: 'Recolher ou expandir',
            ),
            const SizedBox(width: 8),
            BotaoNovo(onTap: () {}),
          ],
        ),
      ],
    );
  }

  Widget _construirSemana() {
    return Row(
      children: [
        for (var i = 0; i < diasSemanaNumeros.length; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          Expanded(
            child: _ItemSemana(
              dia: diasSemanaNumeros[i],
              nome: diasSemanaNomes[i],
              hoje: diasSemanaNumeros[i] == hojeDia,
              futuro: diasSemanaNumeros[i] > hojeDia,
            ),
          ),
        ],
      ],
    );
  }

  Widget _construirProgresso() {
    return Container(
      decoration: BoxDecoration(
        color: Cores.superficieCard,
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        border: Border.all(color: Cores.bordaCard, width: 1),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Progresso de hoje',
                  style: estiloJakarta(
                    tamanho: 15,
                    peso: FontWeight.w700,
                    altura: 1.25,
                    espacamento: -0.15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '4 de 6 hábitos concluídos. Faltam apenas 2 para fechar o dia.',
                  style: estiloInter(
                    tamanho: 13,
                    cor: Cores.textoSecundario,
                    altura: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          const AnelProgresso(progresso: 0.67, percentual: 67),
        ],
      ),
    );
  }

  String _rotuloPeriodo(Periodo periodo) {
    return switch (periodo) {
      Periodo.semana => 'Semana',
      Periodo.mes => 'Mês',
      Periodo.ano => 'Ano',
    };
  }

  Widget _construirPeriodo() {
    return Container(
      decoration: BoxDecoration(
        color: Cores.superficieCard,
        borderRadius: const BorderRadius.all(Radius.circular(14)),
        border: Border.all(color: Cores.bordaCard, width: 1),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          for (var i = 0; i < Periodo.values.length; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Expanded(
              child: _BotaoPeriodo(
                rotulo: _rotuloPeriodo(Periodo.values[i]),
                ativo: _periodo == Periodo.values[i],
                onTap: () => setState(() => _periodo = Periodo.values[i]),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _construirFiltros() {
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (var i = 0; i < categorias.length; i++) ...[
                  if (i > 0) const SizedBox(width: 4),
                  _PilulaFiltro(
                    rotulo: categorias[i],
                    ativa: _filtro == categorias[i],
                    onTap: () => setState(() => _filtro = categorias[i]),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(width: 5),
        BotaoIcone(
          icone: Icones.sliders,
          onTap: () {},
          rotulo: 'Mais filtros',
          tamanho: 26,
          tamanhoIcone: 13,
          redondo: false,
        ),
      ],
    );
  }

  Widget _construirLista() {
    final principais = _principais;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < principais.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          Builder(
            builder: (context) {
              final habito = principais[i];
              return HabitoCard(
                key: ValueKey('card-${habito.id}'),
                habito: habito,
                periodo: _periodo,
                expandido: _expandidos[habito.id]!,
                marcado: _checks[habito.id]!,
                diasSemana: _diasSemana[habito.id]!,
                diasMes: _diasMes[habito.id]!,
                onToggleCheck: () => setState(
                  () => _checks[habito.id] = !_checks[habito.id]!,
                ),
                onToggleExpandir: () => setState(
                  () => _expandidos[habito.id] = !_expandidos[habito.id]!,
                ),
                onToggleDiaSemana: (dia) =>
                    _alternarDia(_diasSemana, habito.id, dia),
                onToggleDiaMes: (dia) => _alternarDia(_diasMes, habito.id, dia),
              );
            },
          ),
        ],
      ],
    );
  }

  Widget _construirConcluidos() {
    final concluidos = _concluidos;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Toque(
            rotulo: 'Concluídos',
            onTap: () =>
                setState(() => _concluidosAbertos = !_concluidosAbertos),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedRotation(
                    turns: _concluidosAbertos ? 0 : -0.25,
                    duration: const Duration(milliseconds: 180),
                    child: const Icone(
                      Icones.chevronDown,
                      cor: Cores.textoTerciario,
                      tamanho: 14,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Concluídos (${concluidos.length})',
                    style: estiloInter(
                      tamanho: 12,
                      peso: FontWeight.w600,
                      cor: Cores.textoTerciario,
                      espacamento: -0.12,
                      altura: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_concluidosAbertos) ...[
          const SizedBox(height: 8),
          for (var i = 0; i < concluidos.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            Builder(
              builder: (context) {
                final habito = concluidos[i];
                return HabitoCardConcluido(
                  key: ValueKey('concluido-${habito.id}'),
                  habito: habito,
                  marcado: _checks[habito.id]!,
                  onToggleCheck: () => setState(
                    () => _checks[habito.id] = !_checks[habito.id]!,
                  ),
                );
              },
            ),
          ],
        ],
      ],
    );
  }
}

class _ItemSemana extends StatelessWidget {
  const _ItemSemana({
    required this.dia,
    required this.nome,
    required this.hoje,
    required this.futuro,
  });

  final int dia;
  final String nome;
  final bool hoje;
  final bool futuro;

  @override
  Widget build(BuildContext context) {
    Color fundo;
    Color borda;
    double larguraBorda;
    Color texto;

    if (futuro) {
      fundo = Cores.diaFuturoFundo;
      borda = Cores.diaFuturoBorda;
      larguraBorda = 1;
      texto = Cores.diaFuturoTexto;
    } else if (hoje) {
      fundo = Cores.fundo;
      borda = Cores.textoPrincipal;
      larguraBorda = 1.5;
      texto = Cores.textoPrincipal;
    } else {
      fundo = Cores.textoPrincipal;
      borda = Cores.textoPrincipal;
      larguraBorda = 1;
      texto = Cores.fundo;
    }

    final item = Column(
      children: [
        Text(
          nome,
          style: estiloInter(
            tamanho: 11,
            peso: hoje ? FontWeight.w600 : FontWeight.w500,
            cor: futuro
                ? Cores.textoSecundario.withValues(alpha: 0.4)
                : hoje
                    ? Cores.textoPrincipal
                    : Cores.textoSecundario,
            espacamento: 0.11,
            altura: 1,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: fundo,
            shape: BoxShape.circle,
            border: Border.all(color: borda, width: larguraBorda),
          ),
          child: Text(
            '$dia',
            style: estiloJakarta(
              tamanho: 13,
              peso: FontWeight.w700,
              cor: texto,
              altura: 1,
            ),
          ),
        ),
      ],
    );

    return Opacity(opacity: futuro ? 0.65 : 1, child: item);
  }
}

class _BotaoPeriodo extends StatelessWidget {
  const _BotaoPeriodo({
    required this.rotulo,
    required this.ativo,
    required this.onTap,
  });

  final String rotulo;
  final bool ativo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Toque(
      rotulo: rotulo,
      onTap: onTap,
      child: Container(
        height: 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: ativo ? Cores.textoPrincipal : Colors.transparent,
          borderRadius: const BorderRadius.all(Radius.circular(10)),
        ),
        child: Text(
          rotulo,
          style: estiloInter(
            tamanho: 13,
            peso: ativo ? FontWeight.w700 : FontWeight.w600,
            cor: ativo ? Cores.fundo : Cores.textoSecundario,
            espacamento: -0.13,
            altura: 1,
          ),
        ),
      ),
    );
  }
}

class _PilulaFiltro extends StatelessWidget {
  const _PilulaFiltro({
    required this.rotulo,
    required this.ativa,
    required this.onTap,
  });

  final String rotulo;
  final bool ativa;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Toque(
      rotulo: rotulo,
      onTap: onTap,
      child: Container(
        height: 26,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: ativa ? Cores.textoPrincipal : Cores.superficieCard,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          border: Border.all(
            color: ativa ? Cores.textoPrincipal : Cores.bordaCard,
            width: 1,
          ),
        ),
        child: Text(
          rotulo,
          maxLines: 1,
          style: estiloInter(
            tamanho: 10.5,
            peso: ativa ? FontWeight.w600 : FontWeight.w500,
            cor: ativa ? Cores.fundo : Cores.textoSecundario,
            altura: 1,
          ),
        ),
      ),
    );
  }
}
