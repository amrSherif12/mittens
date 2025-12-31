import 'package:flutter/material.dart';

class NoDataWidget extends StatelessWidget {
  final String message;
  final String img;
  const NoDataWidget({super.key, required this.img, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 100, child: Image.asset('assets/imgs/$img.png')),
          SizedBox(height: 20),
          Text('Nothing found.', style: TextStyle(fontSize: 28)),
          Text(message, style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
