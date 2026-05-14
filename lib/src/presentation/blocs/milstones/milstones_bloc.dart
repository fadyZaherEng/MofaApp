import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:mofa/src/core/resources/data_state.dart';
import 'package:mofa/src/core/utils/check_filter_status.dart';
import 'package:mofa/src/core/utils/convert_string_to_date_format.dart';
import 'package:mofa/src/domain/entities/home/milstones.dart';
import 'package:mofa/src/domain/entities/shared/filter.dart';
import 'package:mofa/src/domain/entities/shared/sort.dart';
import 'package:mofa/src/domain/usecase/more/get_milstones_use_case.dart';
import 'package:mofa/src/domain/usecase/sort/milstones_sort_use_case.dart';
import 'package:mofa/src/domain/usecase/sort/set_sort_milstones_use_case.dart';

part 'milstones_event.dart';

part 'milstones_state.dart';

class MilstonesBloc extends Bloc<MilstonesEvent, MilstonesState> {
  final MilstonesSortUseCase _milstonesSortUseCase;
  final SetSortMilstonesUseCase _setSortMilstonesUseCase;
  final GetMilstonesUseCase _getMilstonesUseCase;

  MilstonesBloc(
    this._milstonesSortUseCase,
    this._setSortMilstonesUseCase,
    this._getMilstonesUseCase,
  ) : super(MilstonesInitial()) {
    on<GetMilstonesEvent>(_onGetMilstonesEvent);
    on<SearchMilstonesEvent>(_onSearchMilstonesEvent);
    on<FilterMilstonesEvent>(_onFilterTaskEvent);
    on<GetSortedMilstonesEvent>(_onGetSortedMilstonesEvent);
  }

  final List<ProjectMilstones> _milstones = [];

  FutureOr<void> _onGetMilstonesEvent(
      GetMilstonesEvent event, Emitter<MilstonesState> emit) async {
    if (event.isStart) {
      emit(GetMilstonesLoadingState());
    }
    DataState<List<ProjectMilstones>> response = await _getMilstonesUseCase(
      projectId: event.projectId,
      pageSize: event.pageSize,
      skip: event.skip,
    );
    if (response is DataSuccess) {
      _milstones.clear();
      _milstones.addAll(response.data ?? []);
      emit(GetMilstonesSuccessState(_milstones));
    } else if (response is DataFailed) {
      emit(GetMilstonesErrorState(response.message ?? ""));
    }
  }

  // Helper to check if a field contains the search text
  bool _containsIgnoreCase(String value, String searchText) =>
      value.toLowerCase().contains(searchText);

  FutureOr<void> _onSearchMilstonesEvent(
      SearchMilstonesEvent event, Emitter<MilstonesState> emit) {
    emit(GetMilstonesLoadingState());
    final searchText = event.search.trim().toLowerCase();
    if (searchText.isEmpty) {
      emit(GetMilstonesSuccessState(_milstones));
    } else {
      final filteredMilstones = _milstones.where((milstones) {
        return _containsIgnoreCase(
                milstones.name.toLowerCase().trim(), searchText) ||
            _containsIgnoreCase(
                milstones.startDate.toLowerCase().trim(), searchText) ||
            _containsIgnoreCase(
                milstones.endDate.toLowerCase().trim(), searchText) ||
            _containsIgnoreCase(
                milstones.weight.toString().toLowerCase().trim(), searchText) ||
            _containsIgnoreCase(
                milstones.percentDone.toString().toLowerCase().trim(),
                searchText) ||
            _containsIgnoreCase(
                milstones.baselineEndDate.toLowerCase().trim().toString(),
                searchText) ||
            _containsIgnoreCase(milstones.id.toLowerCase().trim(), searchText);
      }).toList();

      emit(SearchMilstonesSuccessState(filteredMilstones));
    }
  }

  FutureOr<void> _onGetSortedMilstonesEvent(
      GetSortedMilstonesEvent event, Emitter<MilstonesState> emit) {
    emit(GetMilstonesLoadingState());
    _setSortMilstonesUseCase(event.sort);
    final sort = event.sort;
    final sortedMilstones =
        _milstonesSortUseCase.sortMilstones(_milstones, sort);
    emit(SortMilstonesState(milstones: sortedMilstones));
  }

  FutureOr<void> _onFilterTaskEvent(
      FilterMilstonesEvent event, Emitter<MilstonesState> emit) {
    emit(GetMilstonesLoadingState());

    final Filter filter = event.filter;

    final filteredMilstones = _milstones.where((milstones) {
      final matchesStatus = milstones.name == filter.statusId.toString();
      final matchesDepartment = milstones.id == filter.departmentId.toString();
      final matchesStartDate =
          isMoreThenOrEqualDate(filter.startDate, milstones.startDate);
      final matchesEndDate = isLessThenDate(filter.endDate, milstones.endDate);

      return checkFilterStatus(
        matchesStatus,
        matchesDepartment,
        matchesStartDate,
        matchesEndDate,
        filter,
      );
    }).toList();

    emit(FilterMilstonesState(milstones: filteredMilstones));
  }
}
