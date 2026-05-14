part of 'strategy_bloc.dart';

@immutable
sealed class StrategyEvent {}

class GetStrategyEvent extends StrategyEvent {
  final bool isMonitoringAndExecution;
  final int pageSize;
  final int skip;
  final bool isStart;

  GetStrategyEvent({
    required this.isMonitoringAndExecution,
    required this.pageSize,
    required this.skip,
    this.isStart = false,
  });
}

class SearchStrategyEvent extends StrategyEvent {
  final String search;

  SearchStrategyEvent({
    required this.search,
  });
}

class GetSortedStrategyEvent extends StrategyEvent {
  final Sort sort;

  GetSortedStrategyEvent({
    required this.sort,
  });
}
