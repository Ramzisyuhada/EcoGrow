import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  final String asset;

  const SocialButton({super.key, required this.asset});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 22,
      backgroundColor: Colors.grey.shade200,
      child: Image.asset(asset, width: 22),
    );
  }
}
