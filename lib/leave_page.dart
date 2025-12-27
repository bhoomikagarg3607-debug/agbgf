import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:agbgf/lib/widgets/background.dart';

class LeavePage extends StatefulWidget {
  const LeavePage({super.key});

  @override
  State<LeavePage> createState() => _LeavePageState();
}

class _LeavePageState extends State<LeavePage> {
  final _formKey = GlobalKey<FormState>();

  DateTime? startDate;
  DateTime? endDate;

  final breakfastController = TextEditingController();
  final lunchController = TextEditingController();
  final dinnerController = TextEditingController();

  String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  Future<void> pickDate(bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Leave Application"),
      ),
      body: AppBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "Apply for Mess Leave",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                buildDateTile(
                  title: "Start Date",
                  date: startDate,
                  onTap: () => pickDate(true),
                ),

                buildDateTile(
                  title: "End Date",
                  date: endDate,
                  onTap: () => pickDate(false),
                ),

                const SizedBox(height: 20),

                buildMealField(
                    "Number of Breakfasts Skipped", breakfastController),
                buildMealField(
                    "Number of Lunches Skipped", lunchController),
                buildMealField(
                    "Number of Dinners Skipped", dinnerController),

                const SizedBox(height: 25),

                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate() &&
                        startDate != null &&
                        endDate != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Leave submitted successfully ✅"),
                        ),
                      );
                      Navigator.pop(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please fill all details"),
                        ),
                      );
                    }
                  },
                  child: const Text("Submit Leave"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildDateTile({
    required String title,
    required DateTime? date,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle:
        Text(date == null ? "Select date" : formatDate(date)),
        trailing: const Icon(Icons.calendar_today),
        onTap: onTap,
      ),
    );
  }

  Widget buildMealField(
      String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Required";
          }
          return null;
        },
      ),
    );
  }
}