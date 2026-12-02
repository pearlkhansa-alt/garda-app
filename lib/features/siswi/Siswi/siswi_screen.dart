import 'package:flutter/material.dart';
import 'package:garda/features/checkup/student_health_history_screen.dart';
import 'package:garda/features/siswi/Siswi/siswi_form_screen.dart';

class _SiswiItem {
  final String id;
  final String initials;
  final String name;
  final String kelas;
  final String kamar;
  final String nis;
  final Color avatarBg;
  final Color avatarText;
  bool hasPhoto;

  _SiswiItem({
    required this.id,
    required this.initials,
    required this.name,
    required this.kelas,
    required this.kamar,
    required this.nis,
    required this.avatarBg,
    required this.avatarText,
    required this.hasPhoto,
  });
}

class SiswiScreen extends StatefulWidget {
  const SiswiScreen({super.key});

  @override
  State<SiswiScreen> createState() => _SiswiScreenState();
}

class _SiswiScreenState extends State<SiswiScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'Semua';
  bool _onlyMissingPhoto = false;

  final List<_SiswiItem> _siswiList = [
    _SiswiItem(
      id: '1',
      initials: 'NM',
      name: 'Nadine Malca',
      kelas: '11 DKV',
      kamar: 'Kamar Khaulah 2.3',
      nis: '20260101',
      avatarBg: const Color(0xFF173831),
      avatarText: const Color(0xFF34D399),
      hasPhoto: true,
    ),
    _SiswiItem(
      id: '2',
      initials: 'FN',
      name: 'Faiha Nabila',
      kelas: '11 RPL',
      kamar: 'Kamar Khadijah 2.2',
      nis: '20260102',
      avatarBg: const Color(0xFF2E1E4A),
      avatarText: const Color(0xFFA78BFA),
      hasPhoto: true,
    ),
    _SiswiItem(
      id: '3',
      initials: 'KA',
      name: 'Khansa Azzahra',
      kelas: '10 TKJ',
      kamar: 'Kamar Khaulah 1.1',
      nis: '20260103',
      avatarBg: const Color(0xFF183B29),
      avatarText: const Color(0xFF4ADE80),
      hasPhoto: false,
    ),
    _SiswiItem(
      id: '4',
      initials: 'AR',
      name: 'Aisyah Rahmawati',
      kelas: '12 RPL',
      kamar: 'Kamar Khadijah 3.1',
      nis: '20260104',
      avatarBg: const Color(0xFF1A2F4B),
      avatarText: const Color(0xFF60A5FA),
      hasPhoto: false,
    ),
  ];

  List<_SiswiItem> get _filteredList {
    final query = _searchController.text.trim().toLowerCase();
    return _siswiList.where((s) {
      final matchesQuery = query.isEmpty ||
          s.name.toLowerCase().contains(query) ||
          s.nis.toLowerCase().contains(query) ||
          s.kamar.toLowerCase().contains(query) ||
          s.kelas.toLowerCase().contains(query);
      final matchesFilter =
          _selectedFilter == 'Semua' || s.kelas == _selectedFilter;
      final matchesPhoto = !_onlyMissingPhoto || !s.hasPhoto;
      return matchesQuery && matchesFilter && matchesPhoto;
    }).toList();
  }

  void _openStudentHistory(_SiswiItem siswi) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const StudentHealthHistoryScreen(),
      ),
    );
  }

  Future<void> _openSiswiForm() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SiswiFormScreen(),
      ),
    );
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalSiswi = _siswiList.length;
    final belumFoto = _siswiList.where((s) => !s.hasPhoto).length;
    final filters = ['Semua', '10 TKJ', '11 DKV', '11 RPL', '12 RPL'];
    final visibleList = _filteredList;

    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 100),
          children: [
            // Badge Asrama
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF2A2A2A)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 3,
                      backgroundColor: Color(0xFF22C55E),
                    ),
                    SizedBox(width: 7),
                    Text(
                      'Asrama Khaulah • Ust. Rahma',
                      style: TextStyle(
                        color: Color(0xFFD4D4D4),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Header Title + Tombol Siswi Baru
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Data Siswi',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Daftar sekali • Otomatis tersimpan',
                      style: TextStyle(
                        color: Color(0xFF8E8E93),
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: _openSiswiForm,
                  icon: const Icon(Icons.add_rounded, size: 16),
                  label: const Text(
                    'Siswi Baru',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1759E6),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 13, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Search Bar (tanpa kotak hitam ganda di dalam)
            Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: const Color(0xFF2A2A2A)),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.search_rounded,
                    color: Color(0xFF7A7A7A),
                    size: 19,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (_) => setState(() {}),
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      decoration: const InputDecoration(
                        hintText: 'Cari nama, NIS, atau kamar...',
                        hintStyle: TextStyle(
                          color: Color(0xFF7A7A7A),
                          fontSize: 12.5,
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
                    size: 17,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // 2 Kartu Statistik (Total Siswi & Belum Foto)
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _onlyMissingPhoto = false),
                    child: Container(
                      height: 114,
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1759E6),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.people_alt_rounded,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                              const CircleAvatar(
                                radius: 11,
                                backgroundColor: Colors.white,
                                child: Icon(
                                  Icons.north_east_rounded,
                                  color: Color(0xFF1759E6),
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Total Siswi',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 1),
                              Text(
                                '$totalSiswi',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(
                        () => _onlyMissingPhoto = !_onlyMissingPhoto),
                    child: Container(
                      height: 114,
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: _onlyMissingPhoto
                              ? const Color(0xFFF59E0B)
                              : const Color(0xFF2A2A2A),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2A2A2A),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.camera_alt_outlined,
                                  color: Color(0xFFD4D4D4),
                                  size: 16,
                                ),
                              ),
                              const CircleAvatar(
                                radius: 11,
                                backgroundColor: Color(0xFF2A2A2A),
                                child: Icon(
                                  Icons.north_east_rounded,
                                  color: Color(0xFFD4D4D4),
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Belum Foto',
                                style: TextStyle(
                                  color: Color(0xFF9E9E9E),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 1),
                              Text(
                                '$belumFoto',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Filter Chips Kelas
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: filters.map((filter) {
                  final isSelected = _selectedFilter == filter;
                  final label =
                      filter == 'Semua' ? 'Semua ($totalSiswi)' : filter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(label),
                      selected: isSelected,
                      onSelected: (_) =>
                          setState(() => _selectedFilter = filter),
                      showCheckmark: false,
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      selectedColor: const Color(0xFF1759E6),
                      backgroundColor: const Color(0xFF1E1E1E),
                      labelStyle: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF9E9E9E),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(
                          color: isSelected
                              ? const Color(0xFF1759E6)
                              : const Color(0xFF2A2A2A),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 12),

            // Daftar Kartu Siswi (Layout compact & rapi)
            ...visibleList.map((siswi) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Material(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => _openStudentHistory(siswi),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 13, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFF292929)),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 17,
                                backgroundColor: siswi.avatarBg,
                                child: Text(
                                  siswi.initials,
                                  style: TextStyle(
                                    color: siswi.avatarText,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 11),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      siswi.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${siswi.kelas} • ${siswi.kamar}',
                                      style: const TextStyle(
                                        color: Color(0xFF8E8E93),
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              InkWell(
                                borderRadius: BorderRadius.circular(8),
                                onTap: _openSiswiForm,
                                child: const Padding(
                                  padding: EdgeInsets.all(5),
                                  child: Icon(
                                    Icons.edit_outlined,
                                    color: Color(0xFF9E9E9E),
                                    size: 16,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              InkWell(
                                borderRadius: BorderRadius.circular(8),
                                onTap: () {
                                  setState(() {
                                    _siswiList
                                        .removeWhere((e) => e.id == siswi.id);
                                  });
                                },
                                child: const Padding(
                                  padding: EdgeInsets.all(5),
                                  child: Icon(
                                    Icons.delete_outline_rounded,
                                    color: Color(0xFFEF4444),
                                    size: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 7),
                            child: Divider(
                              height: 1,
                              color: Color(0xFF282828),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'NIS ${siswi.nis}',
                                style: const TextStyle(
                                  color: Color(0xFF7A7A7A),
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    siswi.hasPhoto = !siswi.hasPhoto;
                                  });
                                },
                                child: Row(
                                  children: [
                                    Icon(
                                      siswi.hasPhoto
                                          ? Icons.check_circle_rounded
                                          : Icons.upload_rounded,
                                      color: siswi.hasPhoto
                                          ? const Color(0xFF22C55E)
                                          : const Color(0xFFF59E0B),
                                      size: 13.5,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      siswi.hasPhoto
                                          ? 'Foto Lengkap'
                                          : 'Upload Foto',
                                      style: TextStyle(
                                        color: siswi.hasPhoto
                                            ? const Color(0xFF22C55E)
                                            : const Color(0xFFF59E0B),
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}