import 'package:flutter/material.dart';
import 'widgets/checkup_app_bar.dart';
import 'widgets/vital_stepper_field.dart';

/// Layar Input Pemeriksaan Kesehatan (Cek Bulanan)
/// Menjaga estetika dark matte (#141414, #1759E6, #333333 -> #141414)
/// dengan field: Periode (Bulan & Tahun + Banner Peringatan), Berat, Tinggi,
/// TD Sistol / TD Diastol, SpO2, Suhu Tubuh, Denyut Nadi, dan Catatan Kesehatan.
class MonthlyCheckupScreen extends StatefulWidget {
  final String studentName;
  final VoidCallback? onSaveTap;

  const MonthlyCheckupScreen({
    super.key,
    this.studentName = 'Nadine Malca',
    this.onSaveTap,
  });

  @override
  State<MonthlyCheckupScreen> createState() => _MonthlyCheckupScreenState();
}

class _MonthlyCheckupScreenState extends State<MonthlyCheckupScreen> {
  final List<String> _months = const [
    'Desember',
    'November',
    'Oktober',
    'September',
  ];
  final List<String> _years = const ['2026', '2025'];

  String _selectedMonth = 'Desember';
  String _selectedYear = '2026';

  final TextEditingController _systolicController =
      TextEditingController(text: '120');
  final TextEditingController _diastolicController =
      TextEditingController(text: '80');
  final TextEditingController _notesController = TextEditingController(
    text: 'Kondisi umum sehat, tidak ada keluhan, flu ringan, dsb.',
  );

  @override
  void dispose() {
    _systolicController.dispose();
    _diastolicController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      body: SafeArea(
        child: Column(
          children: [
            // 1. Top App Bar
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: CheckupAppBar(
                title: 'Input Pemeriksaan Kesehatan',
                bmiStatusText: 'IMT 24,3 • Ideal',
                isIdeal: true,
              ),
            ),

            // 2. Scrollable Form Content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
                children: [
                  // Card 1: Periode Pemeriksaan Bulanan
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF333333), Color(0xFF141414)],
                      ),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: const Color(0xFF27272A)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 26,
                                  height: 26,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1759E6)
                                        .withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  alignment: Alignment.center,
                                  child: const Icon(
                                    Icons.calendar_month_rounded,
                                    color: Color(0xFF3B82F6),
                                    size: 15,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  'Periode Pemeriksaan Bulanan',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              widget.studentName,
                              style: const TextStyle(
                                color: Color(0xFF3B82F6),
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // 2-Column Pill Dropdowns: Bulan & Tahun
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: _PeriodPillDropdown(
                                label: 'Bulan',
                                value: _selectedMonth,
                                items: _months,
                                onChanged: (val) =>
                                    setState(() => _selectedMonth = val),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              flex: 2,
                              child: _PeriodPillDropdown(
                                label: 'Tahun',
                                value: _selectedYear,
                                items: _years,
                                onChanged: (val) =>
                                    setState(() => _selectedYear = val),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Amber Warning Banner
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF59E0B).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: const Color(0xFFF59E0B).withOpacity(0.35),
                            ),
                          ),
                          child: const Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.info_outline_rounded,
                                color: Color(0xFFF59E0B),
                                size: 16,
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Siswi ini sudah memiliki pemeriksaan pada periode ini. Menyimpan akan memperbarui data bulan ini.',
                                  style: TextStyle(
                                    color: Color(0xFFFDE68A),
                                    fontSize: 10.5,
                                    height: 1.35,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Card 2: Data Fisik & Tanda Vital
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF333333), Color(0xFF141414)],
                      ),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: const Color(0xFF27272A)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Data Fisik & Tanda Vital',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Row 1: Berat Badan & Tinggi Badan
                        Row(
                          children: [
                            Expanded(
                              child: VitalStepperField(
                                label: 'Berat Badan (kg)',
                                valueText: '60.0',
                                unit: 'kg',
                                onDecrement: () {},
                                onIncrement: () {},
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: VitalStepperField(
                                label: 'Tinggi Badan (cm)',
                                valueText: '157.0',
                                unit: 'cm',
                                onDecrement: () {},
                                onIncrement: () {},
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Row 2: TD Sistol / TD Diastol
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: VitalPillTextField(
                                label: 'TD Sistol',
                                controller: _systolicController,
                                unit: 'mmHg',
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                              height: 44,
                              child: Center(
                                child: Text(
                                  '/',
                                  style: TextStyle(
                                    color: Color(0xFF71717A),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: VitalPillTextField(
                                label: 'TD Diastol',
                                controller: _diastolicController,
                                unit: 'mmHg',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Row 3: SpO2 & Suhu Tubuh
                        Row(
                          children: [
                            Expanded(
                              child: VitalStepperField(
                                label: 'SpO2 (%)',
                                valueText: '98',
                                unit: '%',
                                onDecrement: () {},
                                onIncrement: () {},
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: VitalStepperField(
                                label: 'Suhu Tubuh (°C)',
                                valueText: '36.5',
                                unit: '°C',
                                onDecrement: () {},
                                onIncrement: () {},
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Row 4: Full-Width Denyut Nadi (bpm)
                        VitalStepperField(
                          label: 'Denyut Nadi (bpm)',
                          valueText: '80',
                          unit: 'bpm',
                          onDecrement: () {},
                          onIncrement: () {},
                        ),
                        const SizedBox(height: 12),

                        // Row 5: Catatan Kesehatan
                        const Text(
                          'Catatan Kesehatan',
                          style: TextStyle(
                            color: Color(0xFFA1A1AA),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0B0C0E),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: const Color(0xFF27272A)),
                          ),
                          child: TextField(
                            controller: _notesController,
                            maxLines: 2,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              height: 1.35,
                            ),
                            decoration: const InputDecoration(
                              filled: false,
                              hintText:
                                  'Kondisi umum sehat, tidak ada keluhan, flu ringan, dsb.',
                              hintStyle: TextStyle(color: Color(0xFF71717A)),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 3. Bottom Sticky CTA Button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
              child: Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1759E6).withOpacity(0.4),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ElevatedButton.icon(
                  onPressed: widget.onSaveTap ?? () {},
                  icon: const Icon(Icons.check_circle_outline_rounded, size: 19),
                  label: const Text(
                    'Perbarui Pemeriksaan',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1759E6),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: const StadiumBorder(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PeriodPillDropdown extends StatelessWidget {
  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;

  const _PeriodPillDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFA1A1AA),
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 5),
        Container(
          height: 42,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF0B0C0E),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: const Color(0xFF27272A)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: const Color(0xFF181A20),
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Color(0xFFA1A1AA),
                size: 18,
              ),
              items: items.map((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) onChanged(val);
              },
            ),
          ),
        ),
      ],
    );
  }
}