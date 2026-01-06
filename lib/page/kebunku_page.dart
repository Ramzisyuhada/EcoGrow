import 'package:flutter/material.dart';
import '../widgets/custom_bottom_nav.dart';

class KebunKuPage extends StatefulWidget {
  const KebunKuPage({super.key});

  @override
  State<KebunKuPage> createState() => _KebunKuPageState();
}

class _KebunKuPageState extends State<KebunKuPage> {
  int _currentIndex = 1; // ecoGrow aktif
  int _tabIndex = 0; // 0 = Semua Tanaman, 1 = Agenda

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ===== FAB SCAN =====
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2E7D32),
        onPressed: () {
          // TODO: scan / tambah tanaman
        },
        child: const Icon(Icons.qr_code_scanner),
      ),

      // ===== BOTTOM NAV =====
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: (i) {
          setState(() => _currentIndex = i);
        },
      ),

      body: SafeArea(
        child: Column(
          children: [
            // ===== APP BAR =====
            _appBar(context),

            // ===== TAB =====
            _segmentTab(),

            const Divider(height: 1),

            // ===== CONTENT =====
            Expanded(
              child: _tabIndex == 0
                  ? _emptyPlantState()
                  : _emptyAgendaState(),
            ),
          ],
        ),
      ),
    );
  }

  // ================= APP BAR =================
  Widget _appBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back),
          ),
          const SizedBox(width: 12),
          const Text(
            "KebunKu",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }

  // ================= SEGMENT TAB =================
  Widget _segmentTab() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            _tabItem("Semua Tanaman", 0),
            _tabItem("Agenda", 1),
          ],
        ),
      ),
    );
  }

  Widget _tabItem(String title, int index) {
    final active = _tabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _tabIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF2E7D32) : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: active ? Colors.white : Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= EMPTY PLANT =================
  Widget _emptyPlantState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          "plant.png", // asset ilustrasi
          height: 120,
        ),
        const SizedBox(height: 24),
        const Text(
          "Anda belum menambahkan tanaman",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            "Tambahkan tanaman pertama Anda dan lakukan rutinitas perawatan tanaman harian Anda",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          onPressed: () {
            // TODO: tambah tanaman
          },
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Text("Tambah tanaman"),
          ),
        ),
      ],
    );
  }

  // ================= EMPTY AGENDA =================
  Widget _emptyAgendaState() {
    return const Center(
      child: Text(
        "Belum ada agenda perawatan",
        style: TextStyle(color: Colors.grey),
      ),
    );
  }
}
