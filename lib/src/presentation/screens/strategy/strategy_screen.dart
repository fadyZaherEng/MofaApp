import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:mofa/generated/l10n.dart';
import 'package:mofa/src/config/routes/routes_manager.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:mofa/src/core/base/widget/base_stateful_widget.dart';
import 'package:mofa/src/core/resources/image_paths.dart';
import 'package:mofa/src/core/utils/show_massage_dialog_widget.dart';
import 'package:mofa/src/core/utils/show_sort_bottom_sheet.dart';
import 'package:mofa/src/di/data_layer_injector.dart';
import 'package:mofa/src/domain/entities/home/stratgy.dart';
import 'package:mofa/src/domain/entities/shared/sort.dart';
import 'package:mofa/src/domain/usecase/get_stratgy_project_use_case.dart';
import 'package:mofa/src/presentation/blocs/strategy/strategy_bloc.dart';
import 'package:mofa/src/presentation/screens/strategy/skeleton/strategy_skeleton.dart';
import 'package:mofa/src/presentation/screens/strategy/widgets/strategy_card_widget.dart';
import 'package:mofa/src/presentation/widgets/build_app_bar_widget.dart';
import 'package:mofa/src/presentation/widgets/build_options_props_widget.dart';
import 'package:mofa/src/presentation/widgets/custom_empty_list_widget.dart';
import 'package:mofa/src/presentation/widgets/search_text_field_widget.dart';

class StrategyScreen extends BaseStatefulWidget {
  const StrategyScreen({super.key});

  @override
  BaseState<StrategyScreen> baseCreateState() => _StrategyScreenState();
}

class _StrategyScreenState extends BaseState<StrategyScreen> {
  final List<Strategy> _strategies = [];
  final TextEditingController controller = TextEditingController();
  bool _isFirst=true;

  StrategyBloc get _bloc => BlocProvider.of<StrategyBloc>(context);
  int _skip = 0;
  int _pageSize = 10;
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    _bloc.add(GetStrategyEvent(
      isMonitoringAndExecution: false,
      pageSize: _pageSize,
      skip: _skip,
      isStart: true,
    ));
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (!_isLoadingMore && _hasMore) {
        _isLoadingMore = true;
        _skip += _pageSize;
        _bloc.add(GetStrategyEvent(
          isMonitoringAndExecution: false,
          pageSize: _pageSize,
          skip: _skip,
        ));
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget baseBuild(BuildContext context) {
    return BlocConsumer<StrategyBloc, StrategyState>(
      listener: (context, state) {
        if (state is GetStrategySuccessState) {
          if (_skip == 0) {
            _strategies.clear();
          }
          _strategies.addAll(state.strategies);
          _isLoadingMore = false;
          _hasMore = state.strategies.length ==
              _pageSize; // أقل من pageSize يعني مفيش بيانات تانية
        } else if (state is GetStrategyErrorState) {
          _showMessageDialog(
            message: state.errorMessage,
            icon: ImagePaths.warning,
          );
        } else if (state is SearchStrategyState) {
          _strategies.clear();
          _strategies.addAll(state.stratgy);
        } else if (state is SortStrategyState) {
          _strategies.clear();
          _strategies.addAll(state.stratgy);
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: buildAppBarWidget(
            context,
            title: S.of(context).strategies,
            isHaveBackButton: true,
            centredTitle: false,
            onBackButtonPressed: () => Navigator.pop(context),
          ),
          body: state is GetStrategyLoadingState
              ? const StrategySkeleton()
              : SingleChildScrollView(
                  controller: _scrollController,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        SearchTextFieldWidget(
                          controller: controller,
                          onChange: (value) {
                            _bloc.add(SearchStrategyEvent(search: value));
                          },
                          onClear: () {
                            controller.clear();
                            _bloc.add(SearchStrategyEvent(search: ''));
                          },
                          searchText: S.of(context).search,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            BuildOptionsPropsWidget(
                              title: S.of(context).sort,
                              image: ImagePaths.icSort,
                              onTap: () => _showSortBottomSheet(context),
                            ),
                            const SizedBox(width: 12),
                          ],
                        ),
                        const SizedBox(height: 32),
                        _strategies.isEmpty
                            ? Center(
                                child: Column(
                                  children: [
                                    const SizedBox(height: 70),
                                    CustomEmptyListWidget(
                                      imagePath: ImagePaths.emptyProject,
                                      text: S.of(context).noRecordFound,
                                    ),
                                  ],
                                ),
                              )
                            : Container(
                                decoration: const BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: ColorSchemes.projectBackground,
                                      offset: Offset(0, 4),
                                      blurRadius: 1,
                                      spreadRadius: 24,
                                    ),
                                  ],
                                ),
                                child: ListView.separated(
                                   shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  scrollDirection: Axis.vertical,
                                  itemBuilder: (context, index) {
                                    if (index == _strategies.length&&_hasMore) {
                                      return const Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 16),
                                        child: Center(
                                          child: SpinKitDoubleBounce(
                                            color: ColorSchemes.primary,
                                          ),
                                        ),
                                      );
                                    }

                                    return StrategyCardWidget(
                                      strategy: _strategies[index],
                                      onTap: (strategy) {
                                        Navigator.pushNamed(
                                          context,
                                          Routes.strategyDetails,
                                          arguments: {"strategy": strategy},
                                        );
                                      },
                                    );
                                  },
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 8),
                                  itemCount:
                                      _strategies.length + (_hasMore ? 1 : 0),
                                ),
                              ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  void _showMessageDialog({
    required String message,
    required String icon,
  }) {
    showMassageDialogWidget(
      context: context,
      text: message,
      icon: icon,
      buttonText: S.of(context).ok,
      onTap: () => Navigator.pop(context),
    );
  }

  void _showSortBottomSheet(BuildContext context) async {
    Sort? selectedSort = await GetSortStrategyUseCase(injector())();
    showSortsBottomSheet(
      context: context,
      isFirst: selectedSort != null && selectedSort.id != -1 ? false : true,
      selectedSort:
          selectedSort != null && selectedSort.id != -1 ? selectedSort : null,
      onSortSelected: (Sort value) {
        _bloc.add(
          GetSortedStrategyEvent(
            sort: value,
          ),
        );
        _isFirst = false;
      },
    );
  }
}
