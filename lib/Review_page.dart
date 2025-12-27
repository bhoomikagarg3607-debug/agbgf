import 'package:flutter/material.dart';

class ReviewPage extends StatefulWidget {
  final String mealType;

  const ReviewPage({super.key, required this.mealType});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  double rating = 3;
  final feedbackController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.mealType} Review"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Rate today's ${widget.mealType}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Slider(
              value: rating,
              min: 1,
              max: 5,
              divisions: 4,
              label: rating.toString(),
              onChanged: (value) {
                setState(() {
                  rating = value;
                });
              },
            ),

            TextFormField(
              controller: feedbackController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Your feedback",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Review submitted successfully ✅"),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Submit Review"),
            ),
          ],
        ),
      ),
    );
  }
}