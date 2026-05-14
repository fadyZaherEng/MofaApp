part of 'milstones_bloc.dart';

@immutable
sealed class MilstonesState {}

final class MilstonesInitial extends MilstonesState {}

final class GetMilstonesSuccessState extends MilstonesState {
  final List<ProjectMilstones> milstones;

  GetMilstonesSuccessState(this.milstones);
}

final class GetMilstonesErrorState extends MilstonesState {
  final String errorMessage;

  GetMilstonesErrorState(this.errorMessage);
}

final class GetMilstonesLoadingState extends MilstonesState {}

final class SearchMilstonesSuccessState extends MilstonesState {
  final List<ProjectMilstones> milstones;

  SearchMilstonesSuccessState(this.milstones);
}

final class SortMilstonesState extends MilstonesState {
  final List<ProjectMilstones> milstones;

  SortMilstonesState({required this.milstones});
}

final class FilterMilstonesState extends MilstonesState {
  final List<ProjectMilstones> milstones;

  FilterMilstonesState({required this.milstones});
}
