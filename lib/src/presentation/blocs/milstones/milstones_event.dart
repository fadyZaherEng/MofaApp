part of 'milstones_bloc.dart';

@immutable
sealed class MilstonesEvent {}

class GetMilstonesEvent extends MilstonesEvent {
  final String projectId;
  final int pageSize;
  final int skip;
  final bool isStart;

  GetMilstonesEvent({
    required this.projectId,
    required this.pageSize,
    required this.skip,
    this.isStart = false,
  });
}

class SearchMilstonesEvent extends MilstonesEvent {
  final String search;

  SearchMilstonesEvent({required this.search});
}

class GetSortedMilstonesEvent extends MilstonesEvent {
  final Sort sort;

  GetSortedMilstonesEvent({
    required this.sort,
  });
}

class FilterMilstonesEvent extends MilstonesEvent {
  final Filter filter;

  FilterMilstonesEvent({required this.filter});
}
