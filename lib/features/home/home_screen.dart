import 'package:flutter/material.dart';
import 'widgets/home_header_widget.dart';
import 'widgets/bento_stat_card.dart';
import 'widgets/health_overview_card.dart';
import 'widgets/recent_checkup_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
          children: [
            // 1. Header Ustazah
            HomeHeaderWidget(
              subtitle: 'Keasramaan Akhwat',
              userName: 'Ustadzah Aisyah 👋',
              onHelpTap: () {},
              onNotificationTap: () {},
            ),
            const SizedBox(height: 16),

            // 2. Card Panjang Greeting (Gradasi Biru #1759E6) di atas Search Bar
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [
                    Color(0xFF1249C6),
                    Color(0xFF1759E6),
                    Color(0xFF2563EB),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF1759E6).withValues(alpha: 0.28),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Periode Desember 2026',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Assalamu’alaikum, Ust. Aisyah!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '6 siswi lagi belum dicek kesehatannya bulan ini.',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 12,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.health_and_safety_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // 3. Search Bar Bersih (Tanpa kotak ganda di dalam)
            Container(
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(23),
                border: Border.all(color: const Color(0xFF2A2A2A)),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.search_rounded,
                    color: Color(0xFF7A7A7A),
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (query) {},
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      decoration: const InputDecoration(
                        hintText: 'Cari siswi atau kamar...',
                        hintStyle: TextStyle(
                          color: Color(0xFF7A7A7A),
                          fontSize: 13,
                        ),
                        filled: false,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        isDense: true,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.tune_rounded,
                    color: Color(0xFF7A7A7A),
                    size: 18,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // 4. Bento Grid 2x2 Proporsional
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 13,
              mainAxisSpacing: 13,
              childAspectRatio: 1.06,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                BentoStatCard(
                  title: 'Total Siswi',
                  value: '148',
                  isPrimaryBlue: true,
                  icon: _build3DIsometricBadge(
                    topColor: const Color(0xFFFDE047),
                    leftColor: const Color(0xFFF59E0B),
                    rightColor: const Color(0xFFD97706),
                    symbol: Icons.medical_services_rounded,
                  ),
                  onTap: () {},
                ),
                BentoStatCard(
                  title: 'Cek Bulan Ini',
                  value: '142',
                  icon: _build3DIsometricBadge(
                    topColor: const Color(0xFF6EE7B7),
                    leftColor: const Color(0xFF10B981),
                    rightColor: const Color(0xFF047857),
                    symbol: Icons.fact_check_rounded,
                  ),
                  onTap: () {},
                ),
                BentoStatCard(
                  title: 'Kamar Asrama',
                  value: '18',
                  icon: _build3DIsometricBadge(
                    topColor: const Color(0xFFFDBA74),
                    leftColor: const Color(0xFFF97316),
                    rightColor: const Color(0xFFC2410C),
                    symbol: Icons.home_work_rounded,
                  ),
                  onTap: () {},
                ),
                BentoStatCard(
                  title: 'Poster Siap Kirim',
                  value: '142',
                  icon: _build3DIsometricBadge(
                    topColor: const Color(0xFF93C5FD),
                    leftColor: const Color(0xFF3B82F6),
                    rightColor: const Color(0xFF1D4ED8),
                    symbol: Icons.bar_chart_rounded,
                  ),
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 5. Ringkasan Kesehatan
            const HealthOverviewCard(
              idealCount: 131,
              watchCount: 11,
              uncheckedCount: 6,
            ),
            const SizedBox(height: 20),

            // 6. Pemeriksaan Terbaru
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Pemeriksaan Terbaru',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: const Text(
                    'Lihat semua',
                    style: TextStyle(
                      color: Color(0xFF3B82F6),
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            RecentCheckupTile(
              initials: 'LA',
              studentName: 'Luh Dayu Aqiarasya',
              roomName: 'Asrama Hafshah 2.1',
              vitalSummary: '46 kg • 156 cm • IMT 18,9',
              statusLabel: 'Ideal',
              timeLabel: 'Baru saja',
              isIdeal: true,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _build3DIsometricBadge({
    required Color topColor,
    required Color leftColor,
    required Color rightColor,
    required IconData symbol,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [topColor, leftColor, rightColor],
        ),
        boxShadow: [
          BoxShadow(
            color: rightColor.withValues(alpha: 0.45),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(symbol, color: Colors.white, size: 22),
    );
  }
}