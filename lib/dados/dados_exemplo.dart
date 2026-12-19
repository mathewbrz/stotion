import 'modelos.dart';

/// Dados de exemplo copiados da referência visual (export do Stitch).
/// Data da referência: sexta-feira, 18 de dezembro de 2026.
const int hojeDia = 18;
const String dataPorExtenso = 'Sexta-feira, 18 de dezembro';
const String saudacao = 'Boa noite,';
const String nomeUsuario = 'Matheus';

const List<int> diasSemanaNumeros = [14, 15, 16, 17, 18, 19, 20];
const List<String> diasSemanaNomes = [
  'Seg',
  'Ter',
  'Qua',
  'Qui',
  'Sex',
  'Sáb',
  'Dom',
];

const List<String> categorias = [
  'Todos',
  'Fitness',
  'Mindset',
  'Work',
  'Development',
];

const Set<int> diasMesExemplo = {
  1,
  2,
  3,
  5,
  6,
  8,
  9,
  11,
  12,
  13,
  14,
  15,
  17,
};

const Set<int> diasSemanaExemplo = {14, 15, 17, 18};

/// Intensidade dos 12 meses no card compacto de Ano.
const List<int> niveisAnoExemplo = [4, 3, 2, 4, 3, 1, 2, 4, 3, 4, 2, 1];

/// Gera o mesmo padrão de 365 dias do script da referência (LCG com semente 42).
List<EstadoDiaAno> gerarAnoExemplo() {
  var seed = 42;
  double nextRand() {
    seed = (seed * 1664525 + 1013904223) % 4294967296;
    return seed / 4294967296;
  }

  var emSequencia = true;
  final estados = <EstadoDiaAno>[];
  for (var i = 0; i < 365; i++) {
    if (i > 351) {
      estados.add(EstadoDiaAno.futuro);
      continue;
    }
    final r = nextRand();
    if (emSequencia) {
      if (r < 0.18) emSequencia = false;
    } else if (r < 0.32) {
      emSequencia = true;
    }
    if (emSequencia) {
      estados.add(r > 0.25 ? EstadoDiaAno.feito : EstadoDiaAno.parcial);
    } else {
      estados.add(r < 0.12 ? EstadoDiaAno.parcial : EstadoDiaAno.nenhum);
    }
  }
  return estados;
}

List<Habito> habitosExemplo() {
  final ano = gerarAnoExemplo();
  return [
    Habito(
      id: 'leitura',
      nome: 'Leitura diária',
      categoria: 'Mindset',
      icone: IconeHabito.livro,
      streak: 7,
      progresso: 0.42,
      concluido: false,
      diasSemanaFeitos: diasSemanaExemplo,
      diasMesFeitos: diasMesExemplo,
      ano: ano,
      diasAnoConcluidos: 194,
      totalDiasAno: 365,
      totalDiasMes: 31,
      totalDiasSemana: 7,
    ),
    Habito(
      id: 'deep_work',
      nome: 'Deep Work & Código',
      categoria: 'Development',
      icone: IconeHabito.codigo,
      streak: 0,
      progresso: 0.53,
      concluido: false,
      diasSemanaFeitos: diasSemanaExemplo,
      diasMesFeitos: diasMesExemplo,
      ano: ano,
      diasAnoConcluidos: 194,
      totalDiasAno: 365,
      totalDiasMes: 31,
      totalDiasSemana: 7,
    ),
    Habito(
      id: 'hidratacao',
      nome: 'Hidratação 2L',
      categoria: 'Fitness',
      icone: IconeHabito.gota,
      streak: 9,
      progresso: 1,
      concluido: true,
      diasSemanaFeitos: const {},
      diasMesFeitos: const {},
      ano: const [],
      diasAnoConcluidos: 0,
      totalDiasAno: 365,
      totalDiasMes: 31,
      totalDiasSemana: 7,
    ),
  ];
}
