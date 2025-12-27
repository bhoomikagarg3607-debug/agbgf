import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class AttendanceQrPage extends StatelessWidget {
  final String studentEmail;
  final String date;

  const AttendanceQrPage({
    super.key,
    required this.studentEmail,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final qrData = "$studentEmail|$date";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance QR"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Show this QR to Admin",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            QrImageView(
              data: qrData,
              size: 220,
              backgroundColor: Colors.white,
            ),

            const SizedBox(height: 20),
            Text(
              "Date: $date",
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}