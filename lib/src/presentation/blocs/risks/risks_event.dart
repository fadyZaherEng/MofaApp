part of 'risks_bloc.dart';

@immutable
sealed class RisksEvent {}

class GetRisksEvent extends RisksEvent {
  final int pageSize;
  final int skip;
  final bool isStart;

  GetRisksEvent({
    required this.pageSize,
    required this.skip,
    this.isStart = false,
  });
}

class GetSortedRiskEvent extends RisksEvent {
  final Sort sort;

  GetSortedRiskEvent({
    required this.sort,
  });
}
