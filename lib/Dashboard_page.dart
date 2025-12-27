import 'package:flutter/material.dart';
import 'package:agbgf/lib/widgets/background.dart';
import 'attendance_qr_page.dart';
import 'review_page.dart';
import 'leave_page.dart';

class DashboardPage extends StatelessWidget {
  final String name;
  final String hostel;
  final String mess;

  const DashboardPage({
    super.key,
    required this.name,
    required this.hostel,
    required this.mess,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        backgroundColor: Colors.blue,
      ),
      body: AppBackground(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [


              Card(
                color: Colors.blue.shade100,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        "Welcome, $name 👋",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text("Hostel: $hostel"),
                      Text("Mess: $mess"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              buildButton(
                context,
                text: "Breakfast Review",
                color: Colors.yellow.shade700,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const ReviewPage(mealType: "Breakfast"),
                    ),
                  );
                },
              ),


              buildButton(
                context,
                text: "Lunch Review",
                color: Colors.orange,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const ReviewPage(mealType: "Lunch"),
                    ),
                  );
                },
              ),


              buildButton(
                context,
                text: "Dinner Review",
                color: Colors.redAccent,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const ReviewPage(mealType: "Dinner"),
                    ),
                  );
                },
              ),


              buildButton(
                context,
                text: "Generate Attendance QR",
                color: Colors.purple,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AttendanceQrPage(studentEmail: '',date: '',),
                    ),
                  );
                },
              ),

              buildButton(
                context,
                text: "Apply Leave",
                color: Colors.grey,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LeavePage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildButton(
      BuildContext context, {
        required String text,
        required Color color,
        required VoidCallback onTap,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onTap,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}