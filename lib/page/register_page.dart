import 'package:flutter/material.dart';
import '../widgets/custom_input_field.dart';
import '../widgets/social_button.dart';
import '../widgets/avatar_picker.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              const Text(
                "Buat Akun",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Lengkapi data pribadi anda dibawah ini.",
                style: TextStyle(color: Colors.grey.shade600),
              ),

              const SizedBox(height: 24),

              /// Avatar
              const Center(child: AvatarPicker()),

              const SizedBox(height: 24),

              const Text("Nama Lengkap",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const CustomInputField(hint: "Masukkan Nama Lengkap"),

              const SizedBox(height: 16),

              const Text("Email",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const CustomInputField(hint: "Masukkan Email"),

              const SizedBox(height: 16),

              const Text("Password",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const CustomInputField(
                hint: "Masukkan Password",
                obscureText: true,
                suffixIcon: Icons.visibility_off,
              ),

              const SizedBox(height: 16),

              const Text("Konfirmasi Password",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const CustomInputField(
                hint: "Masukkan Ulang Password",
                obscureText: true,
                suffixIcon: Icons.visibility_off,
              ),

              const SizedBox(height: 24),

              /// Register Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade300,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text("Daftar"),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: const [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text("Atau"),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                      SocialButton(asset: "Image/Google logo.png"),
                SizedBox(width: 16),
                SocialButton(asset: "Image/Facbook.png"),
            
                ],
              ),

              const SizedBox(height: 20),

              /// Login redirect
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Sudah memiliki akun? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Masuk disini",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
