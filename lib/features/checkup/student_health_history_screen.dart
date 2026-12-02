import 'package:flutter/material.dart';
import 'monthly_checkup_screen.dart';
import 'widgets/student_selector_card.dart';

/// Layar Detail Riwayat Perkembangan Kesehatan Siswi
/// Muncul saat nama siswi (misal: Nadine Malca) diketuk dari halaman Data Siswi.
class StudentHealthHistoryScreen extends StatefulWidget {
  final StudentOption? initialStudent;

  const StudentHealthHistoryScreen({
    super.key,
    this.initialStudent,
  });

  @override
  State<StudentHealthHistoryScreen> createState() =>
      _StudentHealthHistoryScreenState();
}

class _StudentHealthHistoryScreenState
    extends State<StudentHealthHistoryScreen> {
  final List<StudentOption> _students = const [
    StudentOption(
      initials: 'NM',
      name: 'Nadine Malca',
      classAndRoom: '11 DKV - Khaulah 2.3',
    ),
    StudentOption(
      initials: 'FN',
      name: 'Faiha Nabila',
      classAndRoom: '11 RPL - Khaulah 2.2',
    ),
    StudentOption(
      initials: 'MK',
      name: 'Mutiara Khansa',
      classAndRoom: '11 RPL - Khafsah 2.2',
    ),
  ];

  late StudentOption _selectedStudent =
      widget.initialStudent ?? _students.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top App Bar
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.maybePop(context),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF181A20),
                        border: Border.all(color: const Color(0xFF27272A)),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Riwayat Perkembangan Kesehatan',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // 2. Kartu Pilih Siswi (Matte Gradient Card)
              StudentSelectorCard(
                students: _students,
                selectedStudent: _selectedStudent,
                headerTitle: 'Pilih Siswi',
                periodLabel: 'Asrama Khaulah',
                onStudentChanged: (student) {
                  setState(() => _selectedStudent = student);
                },
              ),
              const SizedBox(height: 16),

              // 3. Main Empty State Card (Matte Gradient Card + Dashed Clock + CTA)
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF333333), Color(0xFF141414)],
                    ),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: const Color(0xFF27272A)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Ikon Jam Lingkaran Putus-Putus
                      CustomPaint(
                        painter: _DashedCirclePainter(
                          color: const Color(0xFF71717A).withOpacity(0.65),
                        ),
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF0B0C0E).withOpacity(0.75),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.access_time_rounded,
                            color: Color(0xFFA1A1AA),
                            size: 36,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        'Belum Ada Catatan',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),

                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 250),
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: const TextStyle(
                              color: Color(0xFFA1A1AA),
                              fontSize: 12.5,
                              height: 1.45,
                            ),
                            children: [
                              const TextSpan(
                                text: 'Belum ada riwayat pemeriksaan untuk ',
                              ),
                              TextSpan(
                                text: _selectedStudent.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const TextSpan(text: '.'),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 26),

                      // Tombol Utama Menuju Input Pemeriksaan Kesehatan (Cek Bulanan)
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF1759E6).withOpacity(0.45),
                              blurRadius: 20,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MonthlyCheckupScreen(
                                  studentName: _selectedStudent.name,
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.add_rounded, size: 19),
                          label: const Text(
                            'Input Pemeriksaan Pertama',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1759E6),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 14,
                            ),
                            shape: const StadiumBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  final Color color;
  const _DashedCirclePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const dashCount = 16;
    const sweepAngle = (3.14159265 * 2) / dashCount;
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    for (int i = 0; i < dashCount; i++) {
      canvas.drawArc(rect, i * sweepAngle, sweepAngle * 0.55, false, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}