import 'package:equatable/equatable.dart';

class ProjectMilstones extends Equatable {
  final String id;
  final String name;
  final String startDate;
  final String endDate;
  final int percentDone;
  final String baselineStartDate;
  final String baselineEndDate;
  final int weight;

  const ProjectMilstones({
    this.id = '',
    this.name = '',
    this.startDate = '',
    this.endDate = '',
    this.percentDone = 0,
    this.baselineStartDate = '',
    this.baselineEndDate = '',
    this.weight = 0,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        startDate,
        endDate,
        percentDone,
        baselineStartDate,
        baselineEndDate,
        weight,
      ];
}
