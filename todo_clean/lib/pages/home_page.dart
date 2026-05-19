import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_clean/components/header.dart';
import 'package:todo_clean/components/task_input.dart';
import 'package:todo_clean/components/task_list.dart';
import 'package:todo_clean/controllers/task_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override 
  void initState(){
    super.initState();Future.microtask(() {
    context.read<TaskProvider>().fetchTasks();
  });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      resizeToAvoidBottomInset:false, 
      backgroundColor: const Color.fromARGB(255, 181, 198, 231),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          
          children: [
            const Header(),
            const SizedBox(height: 32),
            TaskForm(),
            const SizedBox(height: 24),
            TaskList()
          ],
        ),
      ),
    );
  }
}