import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HalamanRegisterScreen extends StatefulWidget {
  const HalamanRegisterScreen({super.key});

  @override
  State<HalamanRegisterScreen> createState() => _HalamanRegisterScreenState();
}

class _HalamanRegisterScreenState extends State<HalamanRegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleRegistrasi() {
    if (_formKey.currentState!.validate()) {
      // Jika valid, cetak data
      print('Nama: ${_namaController.text}');
      print('Email: ${_emailController.text}');
      print('Password: ${_passwordController.text}');

      // Kembali ke halaman login menggunakan GetX
      Get.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    const textColor = Color(0xFFEEEEEE);

    return Scaffold(
      backgroundColor: const Color(0xFF11224E),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo
                  Container(
                    width: 120,
                    height: 120,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF87B1B),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person_add_outlined,
                      size: 60,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Nama
                  TextFormField(
                    controller: _namaController,
                    keyboardType: TextInputType.name,
                    style: const TextStyle(color: textColor),
                    decoration: InputDecoration(
                      labelText: 'Nama',
                      hintText: 'Masukkan nama lengkap',
                      labelStyle: const TextStyle(color: textColor),
                      hintStyle: const TextStyle(color: textColor),
                      prefixIcon: const Icon(
                        Icons.person_outlined,
                        color: textColor,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: textColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: textColor,
                          width: 2,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama tidak boleh kosong';
                      }
                      if (value.length < 3) return 'Nama minimal 3 karakter';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Email
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    style: const TextStyle(color: textColor),
                    decoration: InputDecoration(
                      labelText: 'Email',
                      hintText: 'Masukkan email',
                      labelStyle: const TextStyle(color: textColor),
                      hintStyle: const TextStyle(color: textColor),
                      prefixIcon: const Icon(
                        Icons.email_outlined,
                        color: textColor,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: textColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: textColor,
                          width: 2,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email tidak boleh kosong';
                      }
                      if (!value.contains('@')) {
                        return 'Masukkan email yang valid';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Password
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    style: const TextStyle(color: textColor),
                    decoration: InputDecoration(
                      labelText: 'Password',
                      hintText: 'Masukkan password',
                      labelStyle: const TextStyle(color: textColor),
                      hintStyle: const TextStyle(color: textColor),
                      prefixIcon: const Icon(
                        Icons.lock_outlined,
                        color: textColor,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: textColor,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: textColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: textColor,
                          width: 2,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password tidak boleh kosong';
                      }
                      if (value.length < 6) {
                        return 'Password minimal 6 karakter';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  // Register Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _handleRegistrasi,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF87B1B),
                        foregroundColor: textColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                      child: const Text(
                        'Register',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Login Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Punya akun? ',
                        style: TextStyle(color: textColor, fontSize: 14),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.back(); // Kembali ke login
                        },
                        child: const Text(
                          'Login',
                          style: TextStyle(
                            color: Color(0xFFF87B1B),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
