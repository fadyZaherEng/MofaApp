import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:mofa/src/domain/entities/shared/status.dart';

part 'remote_kpi_values.g.dart';

@JsonSerializable()
class RemoteKpiValues {
  final String? name;
  final String? description;
  final int? value;
  final String? color;

  const RemoteKpiValues({
    this.name = '',
    this.description = '',
    this.value = 0,
    this.color = '',
  });

  factory RemoteKpiValues.fromJson(Map<String, dynamic> json) =>
      _$RemoteKpiValuesFromJson(json);

  Map<String, dynamic> toJson() => _$RemoteKpiValuesToJson(this);
}

extension RemoteKpiValuesExt on RemoteKpiValues {
  Status mapToDomain() => Status(
        name: name ?? '',
        description: description ?? '',
        percentage: (value ?? 0).toDouble(),
        id: 0,
        color: colorFromString(color ?? ''),
      );
}

Color colorFromString(String colorName) {
  switch (colorName.toLowerCase()) {
    case 'red':
      return ColorSchemes.red;
    case 'green':
      return Colors.green;
    case 'blue':
      return ColorSchemes.blue;
    case 'orange':
      return Colors.orange;
    case 'yellow':
      return ColorSchemes.yellow;
    case 'purple':
      return ColorSchemes.purple;
    case 'grey':
    case 'gray':
      return ColorSchemes.gray;
    default:
      return ColorSchemes.blue;
  }
}
