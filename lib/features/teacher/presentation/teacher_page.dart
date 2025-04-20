import 'package:flutter/material.dart';
import 'teacher_management.dart';

class TeacherPage extends StatelessWidget {
  const TeacherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Expanded(
            child: TeacherManagement(),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            color: Colors.indigo[50],
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // Add submit logic here
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Submitted successfully!')),
                  );
                },
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Submit'),
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  backgroundColor: Color.fromRGBO(77, 182, 172, 1),
                  foregroundColor: Colors.black87,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
