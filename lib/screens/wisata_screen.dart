// Lokasi: lib/screens/wisata_screen.dart

import 'package:flutter/material.dart';
import 'package:info_wisata/screens/wisata_detail_screen.dart';
import 'package:info_wisata/models/wisata_models.dart'; // Pastikan path ini benar

class WisataScreen extends StatelessWidget {
  final List<Wisata> wisataList;
  final Set<String> favoritIds;
  final Function(String) onToggleFavorit;

  const WisataScreen({
    super.key,
    required this.wisataList,
    required this.favoritIds,
    required this.onToggleFavorit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
        itemCount: wisataList.length,
        itemBuilder: (BuildContext context, int index) {
          final wisata = wisataList[index];
          final isFavorit = favoritIds.contains(wisata.id);

          return Card(
            margin: const EdgeInsets.only(bottom: 16.0),
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            // PERUBAHAN STYLE
            color: Color(0xFF1E1E1E), // Warna card abu-abu gelap
            elevation: 2, // Beri sedikit shadow
            
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  wisata.imageUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  // ... (loadingBuilder dan errorBuilder) ...
                ),
                ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  title: Text(
                    wisata.nama,
                    style: TextStyle(
                      fontSize: 20, 
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // Teks putih
                    ),
                  ),
                  subtitle: Text(
                    '${wisata.kategori} - ${wisata.kota}',
                    style: TextStyle(
                      fontSize: 14, 
                      color: Colors.grey[400], // Teks abu-abu muda
                    ),
                  ),
                  trailing: IconButton(
                    icon: Icon(
                      isFavorit ? Icons.favorite : Icons.favorite_border,
                      // PERUBAHAN STYLE: Favorit (putih) / Non-Favorit (abu-abu)
                      color: isFavorit ? Colors.white : Colors.grey[600],
                      size: 30,
                    ),
                    onPressed: () {
                      onToggleFavorit(wisata.id);
                    },
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WisataDetailScreen(wisata: wisata),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}