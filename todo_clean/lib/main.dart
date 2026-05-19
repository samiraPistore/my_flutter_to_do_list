import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:todo_clean/controllers/task_controller.dart';
import 'package:todo_clean/pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  runApp(
    ChangeNotifierProvider(create: (_) => TaskProvider(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          // No main.dart, defina as cores no tema
          scaffoldBackgroundColor: const Color(0xFFB5C6E7),
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF13339B), primary:  const Color(0xFF13339B) ),
        ),
      
        home: const HomePage(),
      ),
    );
  }
}
