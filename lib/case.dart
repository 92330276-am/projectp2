import 'package:flutter/material.dart';

class Case {
  final int id;
  final String title;
  final IconData icon;

  Case({
    required this.id,
    required this.title,
    required this.icon,
  });

  factory Case.fromJson(Map<String, dynamic> json) {
    // تحويل اسم الأيقونة من String لـ IconData
    IconData iconData;
    switch (json['icon']) {
      case 'local_fire_department':
        iconData = Icons.local_fire_department;
        break;
      case 'warning':
        iconData = Icons.warning;
        break;
      case 'bloodtype':
        iconData = Icons.bloodtype;
        break;
      case 'accessibility_new':
        iconData = Icons.accessibility_new;
        break;
      default:
        iconData = Icons.help_outline;
    }

    return Case(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      icon: iconData,
    );
  }
}