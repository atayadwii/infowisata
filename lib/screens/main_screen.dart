// Lokasi: lib/screens/main_screen.dart

import 'package:flutter/material.dart';
// Hapus SharedPreferences, kita pakai ApiService
import 'package:google_nav_bar/google_nav_bar.dart'; 

import 'package:info_wisata/screens/wisata_screen.dart';
import 'package:info_wisata/screens/kota_screen.dart';
import 'package:info_wisata/screens/favorit_screen.dart';
import 'package:info_wisata/screens/akun_screen.dart';
import 'package:info_wisata/models/wisata_models.dart';
import 'package:info_wisata/services/api_services.dart';

// HAPUS 'dummyWisataList' DARI SINI
// final List<Wisata> dummyWisataList = [ ... ];


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final List<String> _titles = ['Explore Wisata', 'Pilih Kota', 'Favoritku', 'Akunku'];
  late List<Widget> _halaman; // Kita inisialisasi di initState

  // --- STATE BARU ---
  // Kita mulai dengan list kosong, lalu diisi dari API
  List<Wisata> _allWisataList = []; 
  Set<String> _favoritIds = {};
  bool _isLoading = true; // Tetap pakai ini

  @override
  void initState() {
    super.initState();
    // Inisialisasi halaman dengan data kosong dulu
    _halaman = <Widget>[
      WisataScreen(
        wisataList: _allWisataList, // Kirim list kosong
        favoritIds: _favoritIds, // Kirim set kosong
        onToggleFavorit: _toggleFavorit,
      ),
      KotaScreen(),
      FavoritScreen(
        wisataList: _allWisataList, // Kirim list kosong
        favoritIds: _favoritIds,
      ),
      AkunScreen(),
    ];
    
    // Panggil fungsi untuk memuat SEMUA data dari API
    _loadInitialData();
  }
  
  // FUNGSI BARU: Mengambil data wisata & favorit dari API
  void _loadInitialData() async {
    // 1. Ambil data secara bersamaan
    final results = await Future.wait([
      ApiService.instance.getWisata(),
      ApiService.instance.getFavorites(),
    ]);

    // 2. Ambil hasilnya
    final List<Wisata> allWisata = results[0] as List<Wisata>;
    final Set<String> favoritIds = results[1] as Set<String>;

    // 3. Perbarui state (UI)
    setState(() {
      _allWisataList = allWisata;
      _favoritIds = favoritIds;
      _isLoading = false; 
      
      // 4. PENTING: Perbarui widget 'halaman' dengan data baru
      _halaman = <Widget>[
        WisataScreen(
          wisataList: _allWisataList, // Kirim data baru
          favoritIds: _favoritIds, // Kirim data baru
          onToggleFavorit: _toggleFavorit,
        ),
        KotaScreen(),
        FavoritScreen(
          wisataList: _allWisataList, // Kirim data baru
          favoritIds: _favoritIds,
        ),
        AkunScreen(),
      ];
    });
  }

  // FUNGSI BARU: Toggle favorit via API
  void _toggleFavorit(String wisataId) async {
    // 1. Update UI secara instan (Optimistic Update)
    setState(() {
      if (_favoritIds.contains(wisataId)) {
        _favoritIds.remove(wisataId);
      } else {
        _favoritIds.add(wisataId);
      }
      
      // 2. Perbarui juga widget 'halaman'
      // (Ini penting agar FavoritScreen juga update)
      _halaman[0] = WisataScreen(
        wisataList: _allWisataList,
        favoritIds: _favoritIds,
        onToggleFavorit: _toggleFavorit,
      );
      _halaman[2] = FavoritScreen(
        wisataList: _allWisataList,
        favoritIds: _favoritIds,
      );
    });
    
    // 3. Panggil API di background
    // (Kita tidak 'await' agar UI tidak nge-lag)
    try {
      await ApiService.instance.toggleFavorite(wisataId);
    } catch (e) {
      // Jika gagal, kembalikan state (Opsional tapi bagus)
      print("Gagal update favorit, mengembalikan state...");
      setState(() {
        if (_favoritIds.contains(wisataId)) {
          _favoritIds.remove(wisataId);
        } else {
          _favoritIds.add(wisataId);
        }
        // ... perbarui _halaman lagi ...
      });
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // --- (Build method tetap sama persis) ---
  @override
  Widget build(BuildContext buildContext) {
    Color backgroundColor = Color(0xFF121212);
    Color primaryColor = Colors.white;
    Color secondaryColor = Colors.grey[600]!;
    Color cardColor = Color(0xFF1E1E1E);

    if (_isLoading) {
      return Scaffold(
        backgroundColor: backgroundColor,
        body: Center(
          child: CircularProgressIndicator(color: primaryColor),
        ),
      );
    }
    
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0, 
        centerTitle: true,
        title: Text(
          _titles[_selectedIndex],
          style: TextStyle(
            fontFamily: 'Poppins',
            color: primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: _halaman.elementAt(_selectedIndex),
      
      bottomNavigationBar: Container(
        // ... (Kode GNav tetap sama persis) ...
        color: backgroundColor,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8.0),
            child: GNav(
              tabBackgroundColor: cardColor,
              tabBorderRadius: 16,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              gap: 8,
              iconSize: 24,
              color: secondaryColor,
              activeColor: primaryColor,
              tabs: const [
                GButton(icon: Icons.explore_outlined, text: 'Explore'),
                GButton(icon: Icons.search, text: 'Cari Kota'),
                GButton(icon: Icons.favorite_border, text: 'Favorit'),
                GButton(icon: Icons.person_outline, text: 'Akun'),
              ],
              selectedIndex: _selectedIndex,
              onTabChange: _onItemTapped,
            ),
          ),
        ),
      ),
    );
  }
}