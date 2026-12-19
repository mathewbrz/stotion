import 'package:material_ui/material_ui.dart';

import 'cores.dart';

const String fonteCorpo = 'Inter';
const String fonteTitulo = 'Plus Jakarta Sans';

TextStyle estiloInter({
  double tamanho = 12,
  FontWeight peso = FontWeight.w400,
  Color cor = Cores.textoPrincipal,
  double? altura,
  double? espacamento,
}) {
  return TextStyle(
    fontFamily: fonteCorpo,
    fontSize: tamanho,
    fontWeight: peso,
    color: cor,
    height: altura,
    letterSpacing: espacamento,
  );
}

TextStyle estiloJakarta({
  double tamanho = 14,
  FontWeight peso = FontWeight.w600,
  Color cor = Cores.textoPrincipal,
  double? altura,
  double? espacamento,
}) {
  return TextStyle(
    fontFamily: fonteTitulo,
    fontSize: tamanho,
    fontWeight: peso,
    color: cor,
    height: altura,
    letterSpacing: espacamento,
  );
}

ThemeData temaStotion() {
  const esquema = ColorScheme.dark(
    primary: Cores.textoPrincipal,
    onPrimary: Cores.fundo,
    secondary: Cores.textoPrincipal,
    onSecondary: Cores.fundo,
    surface: Cores.fundo,
    onSurface: Cores.textoPrincipal,
    error: Cores.erro,
    onError: Cores.fundo,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: esquema,
    scaffoldBackgroundColor: Cores.fundo,
    fontFamily: fonteCorpo,
    textTheme: const TextTheme().apply(
      bodyColor: Cores.textoPrincipal,
      displayColor: Cores.textoPrincipal,
      fontFamily: fonteCorpo,
    ),
  );
}
