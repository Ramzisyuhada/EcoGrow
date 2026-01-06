import 'package:flutter/material.dart';

// widgets
import '../widgets/weather_header.dart';
import '../widgets/greeting_card.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/quick_action_button.dart';
import '../widgets/category_card.dart';
import '../widgets/custom_bottom_nav.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),

      // ===== FLOATING SCAN BUTTON =====
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2E7D32),
        elevation: 8,
        onPressed: () {
          // TODO: scan tanaman / qr / camera
        },
        child: const Icon(Icons.qr_code_scanner),
      ),

      // ===== BOTTOM NAV =====
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),

      // ===== BODY =====
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            _homeContent(),
            const Center(child: Text("EcoGrow Page")),
            const Center(child: Text("Chat Page")),
            const Center(child: Text("Profile Page")),
          ],
        ),
      ),
    );
  }

  // ================= HOME CONTENT =================
  Widget _homeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 90),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== WEATHER =====
          const WeatherHeader(),

          // ===== GREETING =====
          const GreetingCard(),

          // ===== SEARCH =====
          const SearchBarWidget(),

          const SizedBox(height: 12),

          // ===== QUICK ACTION =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: const [
                QuickActionButton(
                  icon: Icons.notifications,
                  text: "BeritahuKu",
                ),
                SizedBox(width: 12),
                QuickActionButton(
                  icon: Icons.help_outline,
                  text: "Bantuan",
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ===== CATEGORY TITLE =====
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Kategori",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // ===== CATEGORY GRID =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
              children: const [
                CategoryCard(
                  title: "Tumbuhan Berbunga",
                  subtitle: "Plantae Florentes",
                  image: "Image/flower.png",
                ),
                CategoryCard(
                  title: "Sayur dan Buah",
                  subtitle: "Olera et Fructus",
                  image: "Image/fruit.png",
                ),
                CategoryCard(
                  title: "Pakis",
                  subtitle: "Filix",
                  image: "Image/fern.png",
                ),
                CategoryCard(
                  title: "Tanaman Rempah",
                  subtitle: "Herbae aromaticae",
                  image: "Image/spice.png",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
