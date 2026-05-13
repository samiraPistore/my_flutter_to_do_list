import 'package:flutter/material.dart';
import 'package:todo_clean/components/header.dart';
import 'package:todo_clean/components/task_input.dart';
import 'package:todo_clean/components/task_list.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Remova ou deixe true para o teclado empurrar o conteúdo
      resizeToAvoidBottomInset: true, 
      backgroundColor: const Color.fromARGB(255, 181, 198, 231),
      body: SafeArea(
        // O SingleChildScrollView entra aqui para permitir rolar quando o teclado subir
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Header(),
              const SizedBox(height: 32),
              TaskForm(),
              const SizedBox(height: 24),
              Container(
                height: MediaQuery.of(context).size.height * 0.5,
                child: TaskList(),
              )
            ],
          ),
        ),
      ),
    );
  }
}