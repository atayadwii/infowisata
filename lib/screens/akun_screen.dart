// Lokasi: lib/screens/akun_screen.dart

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:info_wisata/screens/login_screen.dart'; // Impor login screen
// BARU: Impor ApiService kita
import 'package:info_wisata/services/api_services.dart'; 

// 1. UBAH JADI STATEFULWIDGET
class AkunScreen extends StatefulWidget {
  const AkunScreen({super.key});

  @override
  State<AkunScreen> createState() => _AkunScreenState();
}

class _AkunScreenState extends State<AkunScreen> {
  // 2. Buat state untuk data user dan loading
  String _userName = 'Memuat...';
  String _userEmail = 'Memuat...';
  bool _isLoading = true;
  bool _isLoggingOut = false; // State untuk tombol logout

  @override
  void initState() {
    super.initState();
    // 3. Panggil fungsi untuk muat data user saat halaman dibuka
    _loadUserData();
  }

  // 4. Fungsi untuk memuat data dari SharedPreferences
  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // Ambil data yang kita simpan saat login
      _userName = prefs.getString('user_name') ?? 'Pengguna';
      _userEmail = prefs.getString('user_email') ?? 'Tidak ada email';
      _isLoading = false;
    });
  }

  // 5. FUNGSI LOGOUT BARU
  Future<void> _handleLogout(BuildContext context) async {
    setState(() {
      _isLoggingOut = true;
    });

    // Panggil ApiService kita
    // Ini akan memanggil API Laravel DAN menghapus data lokal
    await ApiService.instance.logout();

    // Pastikan widget masih ada sebelum navigasi
    if (!mounted) return;

    // Navigasi kembali ke LoginScreen
    Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => LoginScreen()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Tema warna
    Color primaryColor = Colors.white;
    Color secondaryColor = Colors.grey[400]!;
    Color cardColor = Color(0xFF1E1E1E);

    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Akun
          Row(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: cardColor,
                child: Icon(Icons.person, size: 50, color: secondaryColor),
              ),
              SizedBox(width: 20),
              // Tampilkan data dinamis
              _isLoading
                  ? CircularProgressIndicator(color: Colors.white)
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _userName, // Data dari state
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                        Text(
                          _userEmail, // Data dari state
                          style: TextStyle(
                            fontSize: 16,
                            color: secondaryColor,
                          ),
                        ),
                      ],
                    ),
            ],
          ),
          
          SizedBox(height: 32),
          Divider(color: Colors.grey[800]),
          SizedBox(height: 16),

          // Menu (Tetap sama)
          _buildMenuTile(
            context,
            title: 'Edit Profil',
            icon: Icons.edit_outlined,
            onTap: () {},
          ),
          _buildMenuTile(
            context,
            title: 'Pengaturan',
            icon: Icons.settings_outlined,
            onTap: () {},
          ),
          
          Spacer(), 

          // Tombol Logout
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                backgroundColor: cardColor,
                foregroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: Icon(Icons.logout),
              label: _isLoggingOut
                  ? SizedBox( // Tampilkan loading
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.redAccent,
                        strokeWidth: 3,
                      ),
                    )
                  : Text(
                      'Logout', 
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
                    ),
              onPressed: _isLoggingOut ? null : () => _handleLogout(context),
            ),
          ),
        ],
      ),
    );
  }

  // Widget helper (Tetap sama)
  Widget _buildMenuTile(BuildContext context, {required String title, required IconData icon, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: TextStyle(color: Colors.white)),
      trailing: Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }
}