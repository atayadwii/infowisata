// Lokasi: lib/screens/register_screen.dart

import 'package:flutter/material.dart';
import 'package:dio/dio.dart'; // Pastikan Dio diimpor

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // --- (LOGIKA STATE TETAP SAMA) ---
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isLoading = false;

  final Dio dio = Dio();
  final String _baseUrl = 'http://127.0.0.1:8000/api'; 
  // PENTING: Jika pakai Emulator Android, ganti 127.0.0.1 jadi 10.0.2.2

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submitRegister() async {
    // ... (FUNGSI _submitRegister ANDA TETAP SAMA SEPERTI SEBELUMNYA) ...
    // (Tidak perlu disalin ulang jika sudah benar)
    if (_formKey.currentState!.validate() && !_isLoading) {
      setState(() { _isLoading = true; });
      Map<String, dynamic> data = {
        'name': _namaController.text,
        'email': _emailController.text,
        'password': _passwordController.text,
        'password_confirmation': _confirmPasswordController.text,
      };
      try {
        Response response = await dio.post('$_baseUrl/register', data: data, options: Options(headers: {'Accept': 'application/json'}));
        if (response.statusCode == 201) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registrasi Berhasil! Coba login, yuk! 🎉'), backgroundColor: Colors.green));
          Navigator.of(context).pop();
        }
      } on DioException catch (e) {
        String errorMessage = 'Terjadi kesalahan. Coba lagi.';
        if (e.response != null) {
          if (e.response?.statusCode == 422) {
            if (e.response?.data != null && e.response!.data['errors'] is Map) {
              Map<String, dynamic> errors = e.response!.data['errors'];
              if (errors.isNotEmpty) {
                errorMessage = errors.values.first[0];
              }
            } else {
              errorMessage = 'Error validasi.';
            }
          } else {
            errorMessage = 'Error: ${e.response?.statusCode}.';
          }
        } else {
          errorMessage = 'Tidak bisa terhubung ke server.';
        }
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMessage), backgroundColor: Colors.redAccent));
      } catch (e) { 
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error tidak dikenal: ${e.toString()}'), backgroundColor: Colors.red));
      } finally {
        setState(() { _isLoading = false; });
      }
    }
  }

  // --- (UI BUILD METHOD BARU - TEMA HITAM PUTIH) ---
  @override
  Widget build(BuildContext context) {
    // Warna tema
    Color backgroundColor = Color(0xFF121212);
    Color primaryColor = Colors.white;
    Color secondaryColor = Colors.grey[600]!;
    Color buttonTextColor = Color(0xFF121212);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text('Buat Akun Baru'),
        backgroundColor: Colors.transparent,
        foregroundColor: primaryColor,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Create Account',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                Text(
                  'Mulai petualangan wisatamu.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    color: secondaryColor,
                  ),
                ),
                SizedBox(height: 48),

                // Input Nama
                TextFormField(
                  controller: _namaController,
                  decoration: _buildInputDecoration(
                    label: 'Nama kamu',
                    icon: Icons.person_outline,
                  ),
                  style: TextStyle(color: primaryColor),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nama jangan kosong, dong';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Input Email
                TextFormField(
                  controller: _emailController,
                  decoration: _buildInputDecoration(
                    label: 'Email kamu',
                    icon: Icons.email_outlined,
                  ),
                  style: TextStyle(color: primaryColor),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty || !value.contains('@')) {
                      return 'Hmm, email-nya kayaknya salah';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Input Password
                TextFormField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  style: TextStyle(color: primaryColor),
                  decoration: _buildInputDecoration(
                    label: 'Password baru',
                    icon: Icons.lock_outline,
                  ).copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: secondaryColor,
                      ),
                      onPressed: () {
                        setState(() { _isPasswordVisible = !_isPasswordVisible; });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.length < 6) {
                      return 'Password minimal 6 karakter ya';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Input Konfirmasi Password
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: !_isConfirmPasswordVisible,
                  style: TextStyle(color: primaryColor),
                  decoration: _buildInputDecoration(
                    label: 'Ketik ulang password',
                    icon: Icons.lock_outline,
                  ).copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isConfirmPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: secondaryColor,
                      ),
                      onPressed: () {
                        setState(() { _isConfirmPasswordVisible = !_isConfirmPasswordVisible; });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value != _passwordController.text) {
                      return 'Password-nya belum cocok, nih';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 48),

                // Tombol Daftar
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 18),
                    backgroundColor: primaryColor,
                    foregroundColor: buttonTextColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _isLoading ? null : _submitRegister,
                  child: _isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: buttonTextColor,
                            strokeWidth: 3,
                          ),
                        )
                      : Text(
                          'SIGN UP',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.1
                          ),
                        ),
                ),
                SizedBox(height: 24),

                // Link ke Login
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Udah punya akun?',
                      style: TextStyle(color: secondaryColor)
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(); // Kembali ke login
                      },
                      child: Text(
                        'Login di sini!',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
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
    );
  }

  // --- WIDGET HELPER INPUT (TEMA HITAM PUTIH) ---
  InputDecoration _buildInputDecoration({required String label, required IconData icon}) {
    Color secondaryColor = Colors.grey[600]!;
    Color cardColor = Color(0xFF1E1E1E);

    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: secondaryColor),
      prefixIcon: Icon(icon, color: secondaryColor),
      
      filled: true,
      fillColor: cardColor,
      
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.redAccent, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.redAccent, width: 1.5),
      ),
      errorStyle: TextStyle(color: Colors.redAccent[100], fontWeight: FontWeight.bold)
    );
  }
}