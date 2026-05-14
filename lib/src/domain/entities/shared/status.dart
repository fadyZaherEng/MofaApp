import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';

class Status extends Equatable {
  final int id;
  final String name;
  final String description;
  final double percentage;
  final Color color;

  const Status({
    this.id = 0,
    this.description = '',
    this.name = '',
    this.percentage = 0,
    this.color = ColorSchemes.blue,
  });

  factory Status.fromJson(Map<String, dynamic> json) {
    return Status(
      name: json['name'] ?? '',
      percentage: (json['value'] as num?)?.toDouble() ?? 0.0,
      color: _colorFromString(json['color'] ?? ''),
    );
  }

  static Color _colorFromString(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'red':
        return Colors.red;
      case 'green':
        return Colors.green;
      case 'blue':
        return Colors.blue;
      case 'orange':
        return Colors.orange;
      case 'yellow':
        return Colors.yellow;
      case 'purple':
        return Colors.purple;
      case 'grey':
      case 'gray':
        return Colors.grey;
      default:
        return ColorSchemes.blue;
    }
  }

  @override
  List<Object?> get props => [name, percentage, color];
}
