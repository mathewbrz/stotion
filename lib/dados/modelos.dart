enum Periodo { semana, mes, ano }

enum IconeHabito { livro, codigo, gota, halter }

enum EstadoDiaAno { nenhum, feito, parcial, futuro }

class Habito {
  const Habito({
    required this.id,
    required this.nome,
    required this.categoria,
    required this.icone,
    required this.streak,
    required this.progresso,
    required this.concluido,
    required this.diasSemanaFeitos,
    required this.diasMesFeitos,
    required this.ano,
    required this.diasAnoConcluidos,
    required this.totalDiasAno,
    required this.totalDiasMes,
    required this.totalDiasSemana,
  });

  final String id;
  final String nome;
  final String categoria;
  final IconeHabito icone;
  final int streak;

  /// Fração de 0 a 1 exibida na barra de progresso do card expandido.
  final double progresso;

  /// Se o hábito já está concluído (card da seção Concluídos).
  final bool concluido;

  /// Dias do mês (14 a 20) concluídos na semana atual.
  final Set<int> diasSemanaFeitos;

  /// Dias do mês (1 a 31) concluídos no mês atual.
  final Set<int> diasMesFeitos;

  /// Estados dos 365 dias do ano, em ordem (coluna a coluna).
  final List<EstadoDiaAno> ano;

  final int diasAnoConcluidos;
  final int totalDiasAno;
  final int totalDiasMes;
  final int totalDiasSemana;
}
