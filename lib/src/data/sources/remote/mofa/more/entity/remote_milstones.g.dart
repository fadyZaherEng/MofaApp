// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remote_milstones.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RemoteProjectsMilstones _$RemoteProjectsMilstonesFromJson(
        Map<String, dynamic> json) =>
    RemoteProjectsMilstones(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      startDate: json['startDate'] as String? ?? '',
      endDate: json['endDate'] as String? ?? '',
      percentDone: (json['percentDone'] as num?)?.toInt() ?? 0,
      baselineStartDate: json['baselineStartDate'] as String? ?? '',
      baselineEndDate: json['baselineEndDate'] as String? ?? '',
      weight: (json['weight'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$RemoteProjectsMilstonesToJson(
        RemoteProjectsMilstones instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'percentDone': instance.percentDone,
      'baselineStartDate': instance.baselineStartDate,
      'baselineEndDate': instance.baselineEndDate,
      'weight': instance.weight,
    };
