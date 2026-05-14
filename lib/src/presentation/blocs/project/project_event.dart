part of 'project_bloc.dart';

@immutable
sealed class ProjectEvent {}

class GetProjectsEvent extends ProjectEvent {
  final int pageSize;
  final int skip;
  final bool isStart;

  GetProjectsEvent({
    required this.pageSize,
    required this.skip,
    this.isStart = false,
  });
}

class SearchProjectEvent extends ProjectEvent {
  final String search;

  SearchProjectEvent({
    required this.search,
  });
}

class GetSortedProjectsEvent extends ProjectEvent {
  final Sort sort;

  GetSortedProjectsEvent({
    required this.sort,
  });
}

class FilterProjectsEvent extends ProjectEvent {
  final Filter filter;

  FilterProjectsEvent({required this.filter});
}
