import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:mofa/src/core/resources/data_state.dart';
import 'package:mofa/src/domain/entities/home/risks.dart';
import 'package:mofa/src/domain/entities/shared/sort.dart';
import 'package:mofa/src/domain/usecase/more/get_risks_use_case.dart';
import 'package:mofa/src/domain/usecase/sort/riskss_sort_use_case.dart';
import 'package:mofa/src/domain/usecase/sort/set_sort_risks_use_case.dart';

part 'risks_event.dart';

part 'risks_state.dart';

class RisksBloc extends Bloc<RisksEvent, RisksState> {
  final GetRisksUseCase _getRisksUseCase;
  final RisksSortUseCase _risksSortUseCase;
  final SetSortRisksUseCase _setSortRisksUseCase;
  RisksBloc(
    this._getRisksUseCase,
      this._setSortRisksUseCase,
      this._risksSortUseCase,
  ) : super(RisksInitial()) {
    on<GetRisksEvent>(_onGetRisksEvent);
    on<GetSortedRiskEvent>(_onGetSortedRisksEvent);

  }

  final List<Risks> _risks = [];

  FutureOr<void> _onGetRisksEvent(
      GetRisksEvent event, Emitter<RisksState> emit) async {
    if (event.isStart) {
      emit(GetRisksLoadingState());
    }
    final risks = await _getRisksUseCase(
      pageSize: event.pageSize,
      skip: event.skip,
    );
    if (risks is DataSuccess) {
      _risks.clear();
      _risks.addAll(risks.data ?? []);
      emit(GetRisksSuccessState(risks: _risks));
    } else if (risks is DataFailed) {
      emit(GetRisksErrorState(errorMessage: risks.message ?? ""));
    }
  }

  FutureOr<void> _onGetSortedRisksEvent(
      GetSortedRiskEvent event, Emitter<RisksState> emit) {
    emit(GetRisksLoadingState());
    _setSortRisksUseCase(event.sort);
    final sort = event.sort;
    final sortedRisk =
    _risksSortUseCase.sortRisks(_risks, sort);
    emit(SortRisksState(milstones: sortedRisk));
  }
}
