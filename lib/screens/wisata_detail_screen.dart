// Lokasi: lib/screens/wisata_detail_screen.dart

import 'package:flutter/material.dart';
// Pastikan path ini benar
import 'package:info_wisata/models/wisata_models.dart'; 

class WisataDetailScreen extends StatelessWidget {
  final Wisata wisata;
  const WisataDetailScreen({super.key, required this.wisata});

  @override
  Widget build(BuildContext context) {
    // --- PERUBAHAN UI (DARK MODE) ---

    Color backgroundColor = Color(0xFF121212); // Hitam pekat
    Color primaryColor = Colors.white;
    Color secondaryColor = Colors.grey[400]!; // Abu-abu muda
    Color subtleTextColor = Colors.grey[600]!; // Abu-abu
    Color cardColor = Color(0xFF1E1E1E); // Abu-abu gelap

    return Scaffold(
      backgroundColor: backgroundColor, // Background hitam
      appBar: AppBar(
        title: Text(wisata.nama),
        backgroundColor: backgroundColor, // AppBar hitam
        foregroundColor: primaryColor, // Tombol back & judul putih
        elevation: 0, // Hilangkan shadow
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Gambar Utama
            Image.network(
              wisata.imageUrl, // Ini String (Aman)
              height: 250, 
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                // Error builder versi dark mode
                return Container(
                  height: 250,
                  color: cardColor, // Background abu-abu gelap
                  child: Icon(Icons.broken_image, size: 50, color: subtleTextColor),
                );
              },
            ),
            
            // 2. Konten Teks
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul Wisata
                  Text(
                    wisata.nama, // Ini String (Aman)
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: primaryColor, // Teks putih
                    ),
                  ),
                  SizedBox(height: 8),
                  
                  // Kategori & Kota
                  Text(
                    '${wisata.kategori} - ${wisata.kota}', // Ini String (Aman)
                    style: TextStyle(
                      fontSize: 16,
                      color: secondaryColor, // Teks abu-abu muda
                    ),
                  ),
                  SizedBox(height: 16),
                  
                  // Garis pemisah versi dark mode
                  Divider(color: Colors.grey[800]), 
                  
                  SizedBox(height: 16),
                  
                  // Judul Deskripsi
                  Text(
                    'Deskripsi', // Ini String (Aman)
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primaryColor, // Teks putih
                    ),
                  ),
                  SizedBox(height: 8),
                  
                  // Isi Deskripsi
                  Text(
                    wisata.deskripsi, // Ini String (Aman)
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5, 
                      color: secondaryColor, // Teks abu-abu muda
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}