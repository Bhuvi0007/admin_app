import 'package:flutter/material.dart';

class TimetableDisplay extends StatelessWidget {
  final String section;
  final List<List<String>> timetableData;
  final List<List<String>> teacherData;

  TimetableDisplay({
    super.key,
    required this.section,
    required this.timetableData,
    required this.teacherData,
  });

  final List<String> days = [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
  ];

  final List<String> times = [
    "8:30-9:30",
    "9:30-10:30",
    "11:00-12:00",
    "12:00-1:00",
    "2:00-3:00",
    "3:00-4:00",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Text(
            'Semester 3 - $section Timetable',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
        Expanded(
          child: Card(
            elevation: 1,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
              side: BorderSide(color: Colors.grey[300]!),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: _buildTimetableGrid(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimetableGrid() {
    return Table(
      border: TableBorder.all(
        color: Colors.grey[300]!,
        width: 1,
      ),
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      columnWidths: {
        0: const FixedColumnWidth(110),
        for (int i = 0; i < days.length; i++) i + 1: const FlexColumnWidth(1.2),
      },
      children: [
        TableRow(
          decoration: BoxDecoration(
            color: Colors.grey[200],
          ),
          children: [
            _buildHeaderCell('Time Slot'),
            for (String day in days) _buildHeaderCell(day),
          ],
        ),
        for (int i = 0; i < times.length; i++)
          TableRow(
            children: [
              _buildTimeCell(i),
              for (int j = 0; j < days.length; j++) _buildSafeClassCell(i, j),
            ],
          ),
      ],
    );
  }

  Widget _buildHeaderCell(String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildTimeCell(int index) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      color: Colors.grey[100],
      alignment: Alignment.center,
      child: Text(
        _getTimeSlot(index),
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildSafeClassCell(int i, int j) {
    String course = '';
    String teacher = '';

    if (i < timetableData.length && j < timetableData[i].length) {
      course = timetableData[i][j];
    }
    if (i < teacherData.length && j < teacherData[i].length) {
      teacher = teacherData[i][j];
    }

    return _buildClassCell(course, teacher);
  }

  String _getTimeSlot(int index) {
    if (index >= 0 && index < times.length) {
      return times[index];
    }
    return '';
  }

  Widget _buildClassCell(String course, String teacher) {
    final isEmpty = course.trim().isEmpty;

    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      height: 70,
      alignment: Alignment.center,
      child: isEmpty
          ? const SizedBox.shrink()
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  course,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
                if (teacher.trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      teacher,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[700],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
    );
  }
}
