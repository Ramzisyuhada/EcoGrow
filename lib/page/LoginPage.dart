import 'package:flutter/material.dart';
import '../widgets/login_bottom_sheet.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "Image/BackgroundLogin.jpg",
              fit: BoxFit.cover,
            ),
          ),

          /// Bottom Sheet
          const Align(
            alignment: Alignment.bottomCenter,
            child: LoginBottomSheet(),
          )
        ],
      ),
    );
  }
}
