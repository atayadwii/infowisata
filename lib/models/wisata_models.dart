// Lokasi: lib/models/wisata_models.dart

class Wisata {
  final String id;
  final String nama;
  final String kategori;
  final String kota;
  final String imageUrl;
  final String deskripsi;
  // (Kita bisa tambahkan created_at/updated_at jika perlu)

  Wisata({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.kota,
    required this.imageUrl,
    required this.deskripsi,
  });

  // BARU: Factory constructor untuk membuat Wisata dari JSON
  // Ini akan membaca data dari API Laravel
  factory Wisata.fromJson(Map<String, dynamic> json) {
    return Wisata(
      id: json['id'],
      nama: json['nama'],
      kategori: json['kategori'],
      kota: json['kota'],
      // Pastikan nama kolom di Laravel sama
      imageUrl: json['imageUrl'], 
      deskripsi: json['deskripsi'],
    );
  }
}