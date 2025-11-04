// Lokasi: lib/screens/kota_screen.dart

import 'package:flutter/material.dart';

class KotaScreen extends StatefulWidget {
  const KotaScreen({super.key});

  @override
  State<KotaScreen> createState() => _KotaScreenState();
}

class _KotaScreenState extends State<KotaScreen> {
  String? _kotaTerpilih = 'Bandung';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Cari Kota (Manual)',
            style: TextStyle(
              fontSize: 18, 
              fontWeight: FontWeight.bold,
              color: Colors.white, // Teks putih
            ),
          ),
          SizedBox(height: 16),
          
          TextField(
            style: TextStyle(color: Colors.white), // Teks input putih
            decoration: _buildInputDecoration(
              hint: 'Ketik nama kota...',
              icon: Icons.search,
            ),
          ),
          
          SizedBox(height: 32),
          
          Text(
            'Pilih dari Daftar (Dropdown)',
            style: TextStyle(
              fontSize: 18, 
              fontWeight: FontWeight.bold,
              color: Colors.white, // Teks putih
            ),
          ),
          SizedBox(height: 16),
          
          DropdownButtonFormField<String>(
            value: _kotaTerpilih,
            style: TextStyle(color: Colors.white), // Teks dropdown putih
            dropdownColor: Color(0xFF1E1E1E), // Background menu dropdown
            decoration: _buildInputDecoration(icon: Icons.map_outlined),
            items: <String>['Bandung', 'Jakarta', 'Yogyakarta', 'Surabaya']
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (String? newValue) {
              setState(() {
                _kotaTerpilih = newValue;
              });
            },
          ),

          SizedBox(height: 32),
          
          SizedBox(
            width: double.infinity,
            // Tombol Kontras (Tombol Putih, Teks Hitam)
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 18),
                backgroundColor: Colors.white, // Background tombol putih
                foregroundColor: Color(0xFF121212), // Teks tombol hitam
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)
                )
              ),
              onPressed: () {
                print('Kota terpilih: $_kotaTerpilih');
              }, 
              child: Text(
                'Terapkan Pilihan', 
                style: TextStyle(
                  fontSize: 16, 
                  fontWeight: FontWeight.bold
                )
              ),
            ),
          )
        ],
      ),
    );
  }

  // Helper untuk input (Style Dark Mode)
  InputDecoration _buildInputDecoration({String? hint, required IconData icon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey[600]),
      prefixIcon: Icon(icon, color: Colors.grey[600]),
      
      filled: true,
      fillColor: Color(0xFF1E1E1E), // Background input abu-abu gelap
      
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none, // Hilangkan border
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white, width: 1.5), // Border putih saat fokus
      ),
    );
  }
}