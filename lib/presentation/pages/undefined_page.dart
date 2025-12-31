import 'package:flutter/material.dart';

class UndefinedPage extends StatelessWidget {
  const UndefinedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text('Undefined Page', style: TextStyle(fontSize: 30)),
      ),
    );
  }
}
