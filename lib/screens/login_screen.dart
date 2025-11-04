import 'package:flutter/material.dart';
import 'package:info_wisata/screens/main_screen.dart'; 
import 'package:info_wisata/screens/register_screen.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isLoading = false;

  final Dio dio = Dio();
  final String _baseUrl = 'http://127.0.0.1:8000/api'; 

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitLogin() async {
    if (_formKey.currentState!.validate() && !_isLoading) {
      setState(() { _isLoading = true; });
      Map<String, dynamic> data = {
        'email': _emailController.text,
        'password': _passwordController.text,
      };
      try {
        Response response = await dio.post('$_baseUrl/login', data: data, options: Options(headers: {'Accept': 'application/json'}));
        if (response.statusCode == 200) {
          String token = response.data['token'];
          String userName = response.data['user']['name'];
          String userEmail = response.data['user']['email'];
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('auth_token', token);
          await prefs.setString('user_name', userName);
          await prefs.setString('user_email', userEmail);

          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login Berhasil! Welcome back! ✨'), backgroundColor: Colors.green));
          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => MainScreen()));
        }
      } on DioException catch (e) {
        String errorMessage = 'Terjadi kesalahan. Coba lagi.';
        if (e.response?.statusCode == 401) {
          errorMessage = e.response?.data['message'] ?? 'Email atau password salah.';
        } else if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.unknown) {
          errorMessage = 'Tidak bisa terhubung ke server. Cek koneksi Anda.';
        }
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMessage), backgroundColor: Colors.redAccent));
      } finally {
        setState(() { _isLoading = false; });
      }
    }
  }
  

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = Color(0xFF121212); 
    Color primaryColor = Colors.white;
    Color secondaryColor = Colors.grey[600]!;
    Color buttonTextColor = Color(0xFF121212); 

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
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
                  'Welcome Back!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Poppins', 
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                Text(
                  'Masuk untuk lanjut explore wisata.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    color: secondaryColor,
                  ),
                ),
                SizedBox(height: 48),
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


                TextFormField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  style: TextStyle(color: primaryColor),
                  decoration: _buildInputDecoration(
                    label: 'Password rahasia',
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
                    if (value == null || value.isEmpty) {
                      return 'Password-nya diisi dulu, dong';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 12),
                
               
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'Lupa Password?',
                      style: TextStyle(color: secondaryColor),
                    ),
                  ),
                ),
                SizedBox(height: 32),

                // Tombol Login (Putih, Teks Hitam)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 18),
                    backgroundColor: primaryColor, // Tombol putih
                    foregroundColor: buttonTextColor, // Teks hitam
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _isLoading ? null : _submitLogin,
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
                          'LOGIN',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.1
                          ),
                        ),
                ),
                SizedBox(height: 24),

                // Link ke Register
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Baru di sini?', 
                      style: TextStyle(color: secondaryColor)
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => RegisterScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Daftar, yuk!',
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
      fillColor: cardColor, // Background input abu-abu gelap
      
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none, // Hilangkan border
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white, width: 1.5), // Border putih saat fokus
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