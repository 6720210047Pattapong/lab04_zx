import 'package:flutter/material.dart';

import 'activity_model.dart';

class ActivityDetailScreen extends StatelessWidget {
  
  final Activity activity;
  const ActivityDetailScreen({super.key, required this.activity});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียดกิจกรรม')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ชื่อกิจกรรม: ${activity.title}',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 10),
            Text('รหัสกิจกรรม: ${activity.id}'),
            Text('สถานะปัจจุบัน: ${activity.status}'),
            if (activity.imagePath != null) ...[
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  activity.imagePath!,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
            ],
            const Spacer(), 
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
              
                  Navigator.pop(context);
                },
                child: const Text('กลับไปหน้ารายการ'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
