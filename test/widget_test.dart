import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stotion/apresentacao/widgets/botoes.dart';
import 'package:stotion/main.dart';

void main() {
  testWidgets('home segue a referência e alterna período e card expandido',
      (tester) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const StotionApp());
    await tester.pumpAndSettle();

    expect(find.text('Sexta-feira, 18 de dezembro'), findsOneWidget);
    expect(find.text('Boa noite, Matheus', findRichText: true), findsOneWidget);
    expect(find.text('Progresso de hoje'), findsOneWidget);
    expect(find.text('Leitura diária'), findsOneWidget);
    expect(find.text('Deep Work & Código'), findsOneWidget);
    expect(find.text('Concluídos (1)'), findsOneWidget);
    expect(find.text('Hidratação 2L'), findsOneWidget);

    // Período Mês: card compacto ainda não mostra o calendário.
    await tester.tap(find.text('Mês'));
    await tester.pumpAndSettle();
    expect(find.text('Dezembro 2026'), findsNothing);

    // Botão <> expande; o calendário e o rodapé aparecem.
    await tester.tap(find.byType(BotaoExpandir).first);
    await tester.pumpAndSettle();
    expect(find.text('Dezembro 2026'), findsOneWidget);
    expect(find.textContaining('13 de 31', findRichText: true), findsOneWidget);

    // Botão >< recolhe.
    await tester.tap(find.byType(BotaoExpandir).first);
    await tester.pumpAndSettle();
    expect(find.text('Dezembro 2026'), findsNothing);

    // Período Ano: mapa de calor com o rodapé do export.
    await tester.tap(find.text('Ano'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BotaoExpandir).first);
    await tester.pumpAndSettle();
    expect(find.text('2026'), findsOneWidget);
    expect(
      find.textContaining('194 de 365', findRichText: true),
      findsOneWidget,
    );

    // Botão de concluídos recolhe a lista.
    await tester.ensureVisible(find.text('Concluídos (1)'));
    await tester.tap(find.text('Concluídos (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Hidratação 2L'), findsNothing);
  });
}
