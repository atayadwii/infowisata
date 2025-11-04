// Lokasi: lib/screens/favorit_screen.dart

import 'package:flutter/material.dart';
import 'package:info_wisata/models/wisata_models.dart'; // Pastikan path ini benar
import 'package:info_wisata/screens/wisata_detail_screen.dart';

class FavoritScreen extends StatelessWidget {
  final List<Wisata> wisataList;
  final Set<String> favoritIds;
  
  const FavoritScreen({
    super.key, 
    required this.wisataList, 
    required this.favoritIds
  });

  @override
  Widget build(BuildContext context) {
    final List<Wisata> favoritList = wisataList
        .where((wisata) => favoritIds.contains(wisata.id))
        .toList();

    return favoritList.isEmpty 
      ? Center(
          child: Text(
            'Belum ada favorit, nih.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16, 
              color: Colors.grey[600], // Teks abu-abu
            ),
          ),
        )
      : ListView.builder(
          padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
          itemCount: favoritList.length,
          itemBuilder: (BuildContext context, int index) {
            final wisata = favoritList[index];

            return Card(
              margin: const EdgeInsets.only(bottom: 12.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              // PERUBAHAN STYLE
              color: Color(0xFF1E1E1E), // Warna card abu-abu gelap
              elevation: 2,
              child: ListTile(
                contentPadding: EdgeInsets.all(12),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    wisata.imageUrl,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  wisata.nama, 
                  style: TextStyle(
                    fontWeight: FontWeight.bold, 
                    color: Colors.white // Teks putih
                  )
                ),
                subtitle: Text(
                  wisata.kota,
                  style: TextStyle(color: Colors.grey[400]), // Teks abu-abu
                ),
                trailing: Icon(
                  Icons.keyboard_arrow_right, 
                  color: Colors.grey[600] // Ikon abu-abu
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
            );
          },
    );
  }
}