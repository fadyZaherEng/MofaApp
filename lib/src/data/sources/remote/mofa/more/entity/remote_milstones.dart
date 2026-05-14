import 'package:json_annotation/json_annotation.dart';
import 'package:mofa/src/domain/entities/home/milstones.dart';

part 'remote_milstones.g.dart';

@JsonSerializable()
class RemoteProjectsMilstones {
  final String? id;
  final String? name;
  final String? startDate;
  final String? endDate;
  final int? percentDone;
  final String? baselineStartDate;
  final String? baselineEndDate;
  final int? weight;

  const RemoteProjectsMilstones({
    this.id = '',
    this.name = '',
    this.startDate = '',
    this.endDate = '',
    this.percentDone = 0,
    this.baselineStartDate = '',
    this.baselineEndDate = '',
    this.weight = 0,
  });

  factory RemoteProjectsMilstones.fromJson(Map<String, dynamic> json) =>
      _$RemoteProjectsMilstonesFromJson(json);

  Map<String, dynamic> toJson() => _$RemoteProjectsMilstonesToJson(this);
}

extension RemoteProjectsMilstonesX on RemoteProjectsMilstones {
  ProjectMilstones mapToDomain() => ProjectMilstones(
        id: id ?? '',
        name: name ?? '',
        startDate: startDate ?? '',
        endDate: endDate ?? '',
        percentDone: percentDone ?? 0,
        baselineStartDate: baselineStartDate ?? '',
        baselineEndDate: baselineEndDate ?? '',
        weight: weight ?? 0,
      );
}

extension RemoteProjectsProjectMilstonesList on List<RemoteProjectsMilstones> {
  List<ProjectMilstones> mapToDomain() => map((e) => e.mapToDomain()).toList();
}
