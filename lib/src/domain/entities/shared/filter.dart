import 'package:equatable/equatable.dart';

class Filter extends Equatable {
  final String statusName;
  final String departmentName;
  final int statusId;
  final String departmentId;
  final String startDate;
  final String endDate;

  const Filter({
    required this.startDate,
    required this.endDate,
    required this.statusName,
    required this.departmentName,
    required this.statusId,
    required this.departmentId,
  });

  @override
  List<Object?> get props => [
        startDate,
        endDate,
        statusName,
        departmentName,
        statusId,
        departmentId,
      ];

  Filter copyWith({
    String? startDate,
    String? endDate,
    String? statusName,
    String? departmentName,
    int? statusId,
    String? departmentId,
  }) {
    return Filter(
      statusName: statusName ?? this.statusName,
      departmentName: departmentName ?? this.departmentName,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      statusId: statusId ?? this.statusId,
      departmentId: departmentId ?? this.departmentId,
    );
  }
}
