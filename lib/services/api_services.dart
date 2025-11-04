// Lokasi: lib/services/api_service.dart

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
// BARU: Impor model Wisata
import 'package:info_wisata/models/wisata_models.dart'; 

class ApiService {
  ApiService._privateConstructor();
  static final ApiService instance = ApiService._privateConstructor();

  final Dio _dio = Dio();
  final String _baseUrl = 'http://127.0.0.1:8000/api'; 
  // PENTING: Ganti ke 10.0.2.2 jika pakai Android Emulator

  // Helper untuk mengambil token
  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  // Helper untuk setup Dio dengan Token
  Future<void> _setupAuthInterceptor() async {
    final token = await _getToken();
    _dio.interceptors.clear();
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          options.headers['Accept'] = 'application/json';
          return handler.next(options);
        },
      ),
    );
  }

  // --- (Fungsi 'logout' dan 'clearLocalData' tetap sama) ---
  Future<void> logout() async {
    await _setupAuthInterceptor(); 
    try {
      await _dio.post('$_baseUrl/logout');
    } on DioException catch (e) {
      print('API Logout Gagal (tapi kita lanjut): $e');
    } finally {
      await _clearLocalData();
    }
  }

  Future<void> _clearLocalData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('user_name');
    await prefs.remove('user_email');
    await prefs.remove('daftar_favorit');
  }
  // --- Akhir fungsi lama ---


  // --- FUNGSI BARU ---

  // 1. Mengambil SEMUA wisata (Publik, tidak perlu token)
  Future<List<Wisata>> getWisata() async {
    try {
      // Panggil API /wisata yang kita buat di Laravel
      Response response = await _dio.get('$_baseUrl/wisata');
      
      // Ubah List<dynamic> (dari JSON) menjadi List<Wisata>
      List<Wisata> wisataList = (response.data as List)
          .map((json) => Wisata.fromJson(json))
          .toList();
          
      return wisataList;
    } catch (e) {
      print('Gagal mengambil wisata: $e');
      return []; // Kembalikan list kosong jika gagal
    }
  }

  // 2. Mengambil wisata FAVORIT milik user (Perlu token)
  Future<Set<String>> getFavorites() async {
    await _setupAuthInterceptor(); // Pastikan kita kirim token
    try {
      // Panggil API /favorites
      Response response = await _dio.get('$_baseUrl/favorites');
      
      // API ini mengembalikan List<Wisata>
      // Kita ubah menjadi Set<String> (hanya ID-nya)
      Set<String> favoritIds = (response.data as List)
          .map((json) => Wisata.fromJson(json).id)
          .toSet();
          
      return favoritIds;
    } catch (e) {
      print('Gagal mengambil favorit: $e');
      return {}; // Kembalikan set kosong jika gagal
    }
  }

  // 3. Toggle favorit (Perlu token)
  Future<void> toggleFavorite(String wisataId) async {
    await _setupAuthInterceptor(); // Pastikan kita kirim token
    try {
      // Panggil API /wisata/{id}/toggle-favorite
      await _dio.post('$_baseUrl/wisata/$wisataId/toggle-favorite');
      print('Favorite $wisataId toggled');
    } catch (e) {
      print('Gagal toggle favorit: $e');
      // Kita bisa 'throw' error di sini agar UI bisa menanganinya
    }
  }
}