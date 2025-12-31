import 'package:flutter/material.dart';

class ProfileItem extends StatelessWidget {
  final String title;
  final Function() onClick;
  const ProfileItem({super.key, required this.title, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onClick,
      child: Padding(
        padding: const EdgeInsets.only(
          top: 11,
          left: 22,
          right: 22,
          bottom: 11,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: TextStyle(fontSize: 15)),
            Icon(Icons.arrow_forward_rounded, color: Colors.grey[600]),
          ],
        ),
      ),
    );
  }
}
