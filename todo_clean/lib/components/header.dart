import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {

    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 30,),
      
          Text(
            'To-do List',
      
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 0, 3, 47),
            ),
          ),
      
          SizedBox(height: 8),
      
          Text(
            'Organize seu dia',
      
            style: TextStyle(
              fontSize: 20,
               fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 45, 67, 122),
            ),
          ),
        ],
      ),
    );
  }
}