part of 'challenges_bloc.dart';

@immutable
sealed class ChallengesEvent {}

class GetChallengesEvent extends ChallengesEvent {
  final int pageSize;
  final int skip;
  final bool isStart;

  GetChallengesEvent({
    required this.pageSize,
    required this.skip,
    this.isStart = false,
  });
}

class SearchChallengesEvent extends ChallengesEvent {
  final String search;

  SearchChallengesEvent({
    required this.search,
  });
}

class GetSortedChallengesEvent extends ChallengesEvent {
  final Sort sort;

  GetSortedChallengesEvent({
    required this.sort,
  });
}

class FilterChallengesEvent extends ChallengesEvent {
  final Filter filter;

  FilterChallengesEvent({required this.filter});
}
