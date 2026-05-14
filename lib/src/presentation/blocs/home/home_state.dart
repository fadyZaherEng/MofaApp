part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class GetSummariesLoadingState extends HomeState {}

final class GetSummariesSuccessState extends HomeState {
  final List<HomeStatistics> statistics;

  GetSummariesSuccessState(this.statistics);
}

final class GetSummariesErrorState extends HomeState {
  final String message;

  GetSummariesErrorState(this.message);
}

