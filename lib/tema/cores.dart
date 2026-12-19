import 'package:material_ui/material_ui.dart';

/// Cores da referência visual do Stitch (docs/design).
abstract final class Cores {
  // Base
  static const fundo = Color(0xFF08080A);
  static const pontoGradeBranco = Color.fromRGBO(255, 255, 255, 0.045);
  static const pontoGradeLaranja = Color.fromRGBO(224, 109, 68, 0.055);
  static const bordaCabecalho = Color.fromRGBO(255, 255, 255, 0.09);

  // Texto
  static const textoPrincipal = Color(0xFFFAFAFA);
  static const textoSecundario = Color(0xFFA1A1AA);
  static const textoTerciario = Color(0xFF71717A);
  static const icone = Color(0xFFD4D4D8);
  static const iconeHabito = Color(0xFFE4E4E7);
  static const pontoDivisor = Color.fromRGBO(255, 255, 255, 0.32);

  // Superfícies
  static const superficieCard = Color.fromRGBO(24, 24, 27, 0.78);
  static const superficieCardConcluido = Color.fromRGBO(24, 24, 27, 0.52);
  static const bordaCard = Color.fromRGBO(255, 255, 255, 0.10);
  static const bordaCardConcluido = Color.fromRGBO(255, 255, 255, 0.07);
  static const divisor = Color.fromRGBO(255, 255, 255, 0.07);
  static const fundoIconeHabito = Color.fromRGBO(255, 255, 255, 0.05);
  static const bordaIconeHabito = Color.fromRGBO(255, 255, 255, 0.08);
  static const trilha = Color.fromRGBO(255, 255, 255, 0.08);

  // Botões
  static const fundoBotaoIcone = Color.fromRGBO(24, 24, 27, 0.90);
  static const bordaBotaoIcone = Color.fromRGBO(255, 255, 255, 0.12);
  static const fundoBotaoCheck = Color.fromRGBO(8, 8, 10, 0.55);
  static const bordaBotaoCheck = Color.fromRGBO(255, 255, 255, 0.14);
  static const iconeBotaoCheck = Color.fromRGBO(255, 255, 255, 0.22);

  // Streak
  static const textoStreakAcesa = Color(0xFFFDBA74);
  static const textoStreakApagada = Color(0xFF71717A);

  // Faixa da semana
  static const diaFuturoFundo = Color.fromRGBO(0, 0, 0, 0.55);
  static const diaFuturoBorda = Color.fromRGBO(255, 255, 255, 0.08);
  static const diaFuturoTexto = Color.fromRGBO(250, 250, 250, 0.30);

  // Anel de progresso
  static const anelTrilha = Color.fromRGBO(255, 255, 255, 0.16);
  static const ouro1 = Color(0xFFA16207);
  static const ouro2 = Color(0xFFEAB308);
  static const ouro3 = Color(0xFFFDE047);
  static const ouro4 = Color(0xFFFEF9C3);

  // Semana expandida
  static const semanaFuturoFundo = Color.fromRGBO(0, 0, 0, 0.35);
  static const semanaFuturoBorda = Color.fromRGBO(255, 255, 255, 0.05);
  static const semanaFuturoTexto = Color.fromRGBO(161, 161, 170, 0.30);

  // Mês
  static const mesCelulaFundo = Color(0xFF0D0D10);
  static const mesCelulaFuturoFundo = Color(0xFF0A0A0D);
  static const mesCelulaFuturoBorda = Color.fromRGBO(255, 255, 255, 0.04);
  static const quadradoMesFundo = Color.fromRGBO(255, 255, 255, 0.08);
  static const quadradoMesFuturo = Color.fromRGBO(255, 255, 255, 0.045);
  static const linhaConexaoMes = Color.fromRGBO(255, 255, 255, 0.045);

  // Ano
  static const anoMiss = Color(0xFF1B1B1F);
  static const anoParcial = Color.fromRGBO(250, 250, 250, 0.42);
  static const anoFuturo = Color.fromRGBO(255, 255, 255, 0.025);
  static const linhaConexaoAno = Color.fromRGBO(255, 255, 255, 0.04);
  static const retanguloAnoFundo = Color.fromRGBO(255, 255, 255, 0.07);
  static const retanguloAnoLvl1 = Color.fromRGBO(250, 250, 250, 0.18);
  static const retanguloAnoLvl2 = Color.fromRGBO(250, 250, 250, 0.38);
  static const retanguloAnoLvl3 = Color.fromRGBO(250, 250, 250, 0.65);

  // Erro
  static const erro = Color(0xFFF87171);
}
