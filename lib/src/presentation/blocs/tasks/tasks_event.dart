part of 'tasks_bloc.dart';

@immutable
sealed class TasksEvent {}

class GetTasksEvent extends TasksEvent {
  final int pageSize;
  final int skip;
  final bool isStart;

  GetTasksEvent({
    required this.pageSize,
    required this.skip,
    this.isStart = false,
  });
}

class SearchTaskEvent extends TasksEvent {
  final String search;

  SearchTaskEvent({required this.search});
}

class GetSortedTasksEvent extends TasksEvent {
  final Sort sort;

  GetSortedTasksEvent({
    required this.sort,
  });
}

class FilterTasksEvent extends TasksEvent {
  final Filter filter;

  FilterTasksEvent({required this.filter});
}

class TaskUpdateEvent extends TasksEvent {
  final RequestUpdateTasks requestUpdateTasks;
  final int pageSize;
  final int skip;

  TaskUpdateEvent({
    required this.requestUpdateTasks,
    required this.pageSize,
    required this.skip,
  });
}
