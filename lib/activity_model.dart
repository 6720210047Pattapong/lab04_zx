import 'package:flutter/material.dart';

class Activity {
  final String id;
  final String title;
  final String status;
  final IconData icon;
  final String? imagePath; // 👈 1. เพิ่มตัวแปรเก็บรูปภาพ

  Activity({
    required this.id,
    required this.title,
    required this.status,
    this.icon = Icons.local_activity,
    this.imagePath, // 👈 2. เพิ่มใน Constructor
  });
}

// สร้างข้อมูลจำลองสำหรับทดสอบ
final List<Activity> mockActivities = [
  Activity(
    id: '1',
    title: 'Leadership Camp 2025',
    status: 'Approved',
    imagePath: 'img/g01.jpeg',
  ),
  Activity(
    id: '2',
    title: 'AI Workshop',
    status: 'Pending',
    imagePath: 'img/g02.jpeg',
  ),
  Activity(id: '3', title: 'Volunteer Project', status: 'Rejected'),
  Activity(
    id: '4',
    title: 'อินเตอร์',
    status: 'Pending',
    icon: Icons.language,
    imagePath: 'img/international.jpeg',
  ),
  Activity(
    id: '5',
    title: 'ไฟฟ้า',
    status: 'Pending',
    icon: Icons.electrical_services,
    imagePath: 'img/g02.jpeg',
  ),
];
