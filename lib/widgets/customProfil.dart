import 'package:flutter/material.dart';

class CustomProfil extends StatelessWidget {
   final  String imageUrl;
  final String title;
  final bool isCircle;

  const CustomProfil({
    super.key,
    required this.title,
    this.isCircle = true,
    this.imageUrl='',
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 35,
          height: 35,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(isCircle ? 20 : 8),
            image: DecorationImage(
              image: NetworkImage(imageUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),

          ],
        ),
      ],
    );
  }
}