import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:planejamento_evento/pages/tela_configurar.dart';

void main() {
  testWidgets('Tela de configuração abre corretamente', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: TelaConfigurar()),
    );

    expect(find.text('Configuração da atividade'), findsOneWidget);
    expect(find.text('Informações iniciais'), findsOneWidget);
    expect(find.text('Tipo de atividade'), findsOneWidget);
  });
}
