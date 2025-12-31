import 'package:flutter/material.dart';

class CustomErrorWidget extends StatelessWidget {
  final String errorString;
  final VoidCallback onRetry;

  const CustomErrorWidget({
    super.key,
    required this.errorString,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 100, child: Image.asset('assets/imgs/error.png')),
            const SizedBox(height: 10),
            const Text(
              'Oops!',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
            ),
            Text(
              errorString,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 140,
              height: 40,
              child: OutlinedButton(
                onPressed: onRetry,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.black26, width: 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text(
                  'TRY AGAIN',
                  style: TextStyle(
                    fontSize: 14,
                    letterSpacing: 1,
                    color: Colors.black54,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
