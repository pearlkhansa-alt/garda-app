import 'package:flutter/material.dart';

class StudentOption {
  final String initials;
  final String name;
  final String classAndRoom;

  const StudentOption({
    required this.initials,
    required this.name,
    required this.classAndRoom,
  });
}

class StudentSelectorCard extends StatelessWidget {
  final List<StudentOption> students;
  final StudentOption selectedStudent;
  final String headerTitle;
  final String periodLabel;
  final ValueChanged<StudentOption> onStudentChanged;

  const StudentSelectorCard({
    super.key,
    required this.students,
    required this.selectedStudent,
    this.headerTitle = 'Pilih Siswi Terdaftar',
    this.periodLabel = 'Periode: Okt 2026',
    required this.onStudentChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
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
              Text(
                headerTitle,
                style: const TextStyle(
                  color: Color(0xFFA1A1AA),
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                periodLabel,
                style: const TextStyle(
                  color: Color(0xFF3B82F6),
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF0B0C0E),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: const Color(0xFF27272A)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<StudentOption>(
                value: selectedStudent,
                isExpanded: true,
                itemHeight: 52,
                dropdownColor: const Color(0xFF181A20),
                icon: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Color(0xFFA1A1AA),
                  size: 20,
                ),
                items: students.map((student) {
                  return DropdownMenuItem<StudentOption>(
                    value: student,
                    child: Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF1759E6).withOpacity(0.22),
                            border: Border.all(
                              color: const Color(0xFF1759E6).withOpacity(0.4),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            student.initials,
                            style: const TextStyle(
                              color: Color(0xFF60A5FA),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '${student.name} (${student.classAndRoom})',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) onStudentChanged(val);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}