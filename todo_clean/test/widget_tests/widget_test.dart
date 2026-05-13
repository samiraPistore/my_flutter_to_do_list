import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:todo_clean/components/task_list.dart';
import 'package:todo_clean/components/task_tile.dart';
import 'package:todo_clean/controllers/task_controller.dart';
import 'package:todo_clean/pages/home_page.dart';

void main() {
  testWidgets(' mostra "nenhuma tarefa cadastrada" se lista estiver vazia', (
    widgetTester,
  ) async {
    await widgetTester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => TaskProvider(),
        child: const MaterialApp(home: HomePage()),
      ),
    );

    expect(find.text('Nenhuma tarefa cadastrada!'), findsOneWidget);
  });

  testWidgets('nome renderizado corretamente', (widgetTester) async {
    final provider = TaskProvider();

    provider.addTask('Comprar café', 'Descrip');
    await widgetTester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ChangeNotifierProvider<TaskProvider>.value(
            value: provider,
            child: Column(children: [TaskList()]),
          ),
        ),
      ),
    );
    expect(find.text('Comprar café'), findsOneWidget);
  });

  testWidgets('Deve remover task ao ciclar excluir', (widgetTester) async {
    final provider = TaskProvider();

    provider.addTask('Tarefa para deletar', 'Descrip');
    await widgetTester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ChangeNotifierProvider<TaskProvider>.value(
            value: provider,
            child: Column(children: [TaskList()]),
          ),
        ),
      ),
    );
    expect(find.text('Tarefa para deletar'), findsOneWidget);
    final deleteBtn = find.byIcon(Icons.delete);
    await widgetTester.tap(deleteBtn);

    await widgetTester.pump();
    expect(find.text('Tarefa para Deletar'), findsNothing);
    expect(find.text('Nenhuma tarefa cadastrada!'), findsOneWidget);
  });

  testWidgets('Não deve adicionar tarefa se o título for apenas espaços', (
    widgetTester,
  ) async {
    // 1. Injeta o Provider
    await widgetTester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => TaskProvider(),
        child: const MaterialApp(home: HomePage()),
      ),
    );

    // 2. Insere espaços buscando input com key 'campo_adicionar_tarefa'
    await widgetTester.enterText(
      find.byKey(const Key('campo_adicionar_tarefa')),
      '   ',
    );

    // 3. Garante que o botão Salvar seja encontrado e esteja visível
    final salvarBtn = find.text('Salvar');
    expect(salvarBtn, findsOneWidget);

    await widgetTester.tap(salvarBtn);

    // 4. Aguarda a atualização do estado
    await widgetTester.pumpAndSettle();

    // 5. Verifica se o TaskTile NÃO existe
    expect(find.byType(TaskTile), findsNothing);
  });

  testWidgets('Toggle para marcar concluido funciona', (widgetTester) async {
    final provider = TaskProvider();

    provider.addTask('Tarefa para concluir', 'Descrip');

    await widgetTester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ChangeNotifierProvider<TaskProvider>.value(
            value: provider,
            child: Column(children: [TaskList()]),
          ),
        ),
      ),
    );
    expect(find.text('Tarefa para concluir'), findsOneWidget);
    final isDone = find.byType(Checkbox);
    await widgetTester.tap(isDone);

    await widgetTester.pump();
    // No lugar do expect(, matcher)
    final checkbox = widgetTester.widget<Checkbox>(find.byType(Checkbox));
    expect(checkbox.value, isTrue);
  });

 testWidgets('Deve desmarcar uma tarefa quando clicar novamente', (widgetTester) async {
  final provider = TaskProvider();

  // 1. IMPORTANTE: Adicione a tarefa e já marque ela como concluída no setup
  provider.addTask('Tarefa para desmarcar', 'Descrição');
  final id = provider.tasks.first.id;
  provider.isDone(id); // Forçamos ela a começar como TRUE

  await widgetTester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: ChangeNotifierProvider<TaskProvider>.value(
          value: provider,
          child: Column(children: [const TaskList()]),
        ),
      ),
    ),
  );

  // 2. Verifica se ela realmente começou marcada
  final checkboxInicial = widgetTester.widget<Checkbox>(find.byType(Checkbox));
  expect(checkboxInicial.value, isTrue);

  // 3. AÇÃO: Clica para desmarcar
  await widgetTester.tap(find.byType(Checkbox));
  await widgetTester.pumpAndSettle();

  // 4. VERIFICAÇÃO: Agora o value deve ser FALSE
  final checkboxFinal = widgetTester.widget<Checkbox>(find.byType(Checkbox));
  expect(checkboxFinal.value, isFalse);
});


  
}
