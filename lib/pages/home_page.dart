import 'package:flutter/material.dart';
import 'map_page.dart';
import 'places_list_page.dart';
import 'about_page.dart'; // TAMBAHKAN INI
import '../widgets/custom_bottom_nav.dart';
import '../widgets/custom_drawer.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          // Welcome Section - FIXED HEIGHT
          Container(
            height: 120, // FIXED HEIGHT
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Selamat Datang!',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Jelajahi tempat menarik',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                ),
              ],
            ),
          ),

          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              height: 50, // FIXED HEIGHT
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.search_rounded, color: Colors.grey[500], size: 20),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Cari tempat...',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6366F1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.tune_rounded,
                        color: Colors.white, size: 18),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Quick Actions - SUPER SIMPLE VERSION
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Fitur Utama',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16),

                // PAKAI LISTVIEW SEDERHANA - PASTI AMAN
                Column(
                  children: [
                    _buildSimpleFeatureItem(
                      Icons.map_rounded,
                      'Peta Interaktif',
                      const Color(0xFF6366F1),
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const MapPage())),
                    ),
                    const SizedBox(height: 12),
                    _buildSimpleFeatureItem(
                      Icons.location_on_rounded,
                      'Lokasi Terdekat',
                      const Color(0xFF10B981),
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),
                    _buildSimpleFeatureItem(
                      Icons.explore_rounded,
                      'Jelajahi Tempat',
                      const Color(0xFFF59E0B),
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const PlacesListPage())),
                    ),
                    const SizedBox(height: 12),
                    _buildSimpleFeatureItem(
                      Icons.favorite_rounded,
                      'Favorit Saya',
                      const Color(0xFFEF4444),
                      onTap: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Popular Places - SIMPLIFIED
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Tempat Populer',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const PlacesListPage()),
                        );
                      },
                      child: const Text(
                        'Lihat Semua',
                        style: TextStyle(
                          color: Color(0xFF6366F1),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 150, // FIXED HEIGHT
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildSimplePlaceCard(
                          'Monas', 'Jakarta', 4.8, const Color(0xFF6366F1)),
                      const SizedBox(width: 12),
                      _buildSimplePlaceCard('TMII', 'Jakarta Timur', 4.5,
                          const Color(0xFF10B981)),
                      const SizedBox(width: 12),
                      _buildSimplePlaceCard('Kota Tua', 'Jakarta Barat', 4.3,
                          const Color(0xFFF59E0B)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40), // EXTRA SPACING DI BOTTOM
        ],
      ),
    );
  }

  // SIMPLE FEATURE ITEM - PASTI TIDAK OVERFLOW
  Widget _buildSimpleFeatureItem(IconData icon, String title, Color color,
      {VoidCallback? onTap}) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
        onTap: onTap,
      ),
    );
  }

  // SIMPLE PLACE CARD - PASTI TIDAK OVERFLOW
  Widget _buildSimplePlaceCard(
      String name, String location, double rating, Color color) {
    return Container(
      width: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon placeholder
          Container(
            height: 80,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              color: color.withOpacity(0.1),
            ),
            child: Center(
              child: Icon(Icons.location_on_rounded, size: 32, color: color),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  location,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.star_rounded, color: Colors.amber, size: 12),
                    const SizedBox(width: 2),
                    Text(
                      rating.toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
