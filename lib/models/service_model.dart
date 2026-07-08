import 'package:flutter/material.dart';

class ServiceModel {
  final String title;
  final String description;
  final String icon;

  const ServiceModel({
    required this.title,
    required this.description,
    required this.icon,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) => ServiceModel(
        title: json['title'] ?? '',
        description: json['description'] ?? '',
        icon: json['icon'] ?? 'star',
      );

  /// Maps the string icon key from JSON to a concrete Material icon.
  IconData get iconData {
    switch (icon) {
      case 'phone_iphone':
        return Icons.phone_iphone_rounded;
      case 'cloud_sync':
        return Icons.cloud_sync_rounded;
      case 'architecture':
        return Icons.architecture_rounded;
      case 'hub':
        return Icons.hub_rounded;
      default:
        return Icons.star_rounded;
    }
  }
}
