import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:todo_clean/main.dart' as app; // Importa seu arquivo principal

void main() {
  // 1. Inicializa o motor de testes
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Fluxo de adicionar tarefa', (WidgetTester tester) async {
    // 2. Abre o seu App
    app.main();
    await tester.pumpAndSettle(); // Espera as animações acabarem

    // 3. Encontra os elementos da tela
    // Usamos o texto que aparece na tela para achar os botões/campos
    final nameField = find.byType(TextField).at(0); 
    final descField = find.byType(TextField).at(1);
    final btnSalvar = find.text('Salvar');

    // 4. Age como um usuário
    await tester.enterText(nameField, 'Aprendendo Testes');
    await tester.enterText(descField, 'Estudando integração com Gemini');
    
    // Fecha o teclado (importante para o teste não travar)
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    // Clica no botão
    await tester.tap(btnSalvar);
    
    // 5. Espera o App reagir (o tempo da API responder)
    await tester.pumpAndSettle();

    // 6. O Momento da Verdade: A tarefa apareceu na lista?
    expect(find.text('Aprendendo Testes'), findsOneWidget);
  });


   testWidgets('Deve remover task ao ciclar excluir', (WidgetTester tester) async {
      // 2. Abre o seu App
    app.main();
    await tester.pumpAndSettle(); // Espera as animações acabarem

    // 3. Encontra os elementos da tela
    // Usamos o texto que aparece na tela para achar os botões/campos
    final nameField = find.byType(TextField).at(0); 
    final descField = find.byType(TextField).at(1);
    final btnSalvar = find.text('Salvar');

    // 4. Age como um usuário
    await tester.enterText(nameField, 'Tarefa para deletar 2');
    await tester.enterText(descField, 'Estudando integração com Gemini');
    
    // Fecha o teclado (importante para o teste não travar)
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    // Clica no botão
    await tester.tap(btnSalvar);
    
    // 5. Espera o App reagir (o tempo da API responder)
    await tester.pumpAndSettle();

    expect(find.text('Tarefa para deletar 2'), findsOneWidget);
    final deleteBtn = find.byIcon(Icons.delete).first;
    await tester.tap(deleteBtn);
     await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    await tester.pump();
    expect(find.text('Tarefa para deletar 2'), findsNothing);
  });

}