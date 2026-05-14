import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:mofa/generated/l10n.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:mofa/src/core/base/widget/base_stateful_widget.dart';
import 'package:mofa/src/core/resources/image_paths.dart';
import 'package:mofa/src/core/utils/show_filter_bottom_sheet.dart';
import 'package:mofa/src/core/utils/show_massage_dialog_widget.dart';
import 'package:mofa/src/core/utils/show_sort_bottom_sheet.dart';
import 'package:mofa/src/di/data_layer_injector.dart';
import 'package:mofa/src/domain/entities/home/deliverables.dart';
import 'package:mofa/src/domain/entities/shared/filter.dart';
import 'package:mofa/src/domain/entities/shared/sort.dart';
import 'package:mofa/src/domain/usecase/sort/get_sort_deliverables_use_case.dart';
import 'package:mofa/src/presentation/blocs/deliverables/delivrables_bloc.dart';
import 'package:mofa/src/presentation/blocs/deliverables/delivrables_event.dart';
import 'package:mofa/src/presentation/blocs/deliverables/delivrables_state.dart';
import 'package:mofa/src/presentation/screens/deliverables/widgets/delivrables_card_widget.dart';
import 'package:mofa/src/presentation/screens/pointers_tool/skeleton/pointer_skeleton.dart';
import 'package:mofa/src/presentation/widgets/build_app_bar_widget.dart';
import 'package:mofa/src/presentation/widgets/build_options_props_widget.dart';
import 'package:mofa/src/presentation/widgets/custom_empty_list_widget.dart';
import 'package:mofa/src/presentation/widgets/search_text_field_widget.dart';

class DeliverablesScreen extends BaseStatefulWidget {
  final bool isShowBackButton;

  const DeliverablesScreen({
    super.key,
    this.isShowBackButton = false,
  });

  @override
  BaseState<DeliverablesScreen> baseCreateState() => _DeliverablesScreenState();
}

class _DeliverablesScreenState extends BaseState<DeliverablesScreen> {
  final List<Deliverbles> _deliverables = [];
  final TextEditingController controller = TextEditingController();
  Filter? _filter;

  DelivrablesBloc get _bloc => BlocProvider.of<DelivrablesBloc>(context);
  int _skip = 0;
  int _pageSize = 10;
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;
  bool _hasMore = true;
  bool _isFirst=true;

  @override
  void initState() {
    super.initState();
    _bloc.add(GetDelivrablesEvent(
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
        _bloc.add(GetDelivrablesEvent(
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
    return BlocConsumer<DelivrablesBloc, DelivrablesState>(
      listener: (context, state) {
        if (state is GetDelivrablesSuccessState) {
          _deliverables.clear();
          _deliverables.addAll(state.delivrables);
        } else if (state is GetDelivrablesErrorState) {
          _showMessageDialog(
            message: state.errorMessage,
            icon: ImagePaths.warning,
          );
        } else if (state is SearchDelivrablesSuccessState) {
          if (_skip == 0) {
            _deliverables.clear();
          }
          _deliverables.addAll(state.delivrables);
          _isLoadingMore = false;
          _hasMore = state.delivrables.length ==
              _pageSize; // أقل من pageSize يعني مفيش بيانات تانية
        } else if (state is SortDelivrablesState) {
          _deliverables.clear();
          _deliverables.addAll(state.delivrables);
        } else if (state is FilterDelivrablesState) {
          _deliverables.clear();
          _deliverables.addAll(state.delivrables);
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: buildAppBarWidget(
            context,
            title: S.of(context).deliverables,
            isHaveBackButton: true,
            centredTitle: true,
            onBackButtonPressed: () => Navigator.pop(context),
          ),
          body: state is GetDelivrablesLoadingState
              ? const PointersSkeleton()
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
                            _bloc.add(SearchDeliverablesEvent(search: value));
                          },
                          onClear: () {
                            controller.clear();
                            _bloc.add(SearchDeliverablesEvent(search: ''));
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
                            BuildOptionsPropsWidget(
                              title: S.of(context).filter,
                              image: ImagePaths.icFilter,
                              onTap: () => _showFilterBottomSheet(context),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),
                        _deliverables.isEmpty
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
                                    if (index == _deliverables.length&&_hasMore) {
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

                                    return DelivrableCardWidget(
                                      deliverables: _deliverables[index],
                                      onTap: (deliverables) {},
                                    );
                                  },
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 8),
                                  itemCount:
                                      _deliverables.length + (_hasMore ? 1 : 0),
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
    Sort? selectedSort = await GetSortDeliverablesUseCase(injector())();

    showSortsBottomSheet(
      context: context,
      isFirst: selectedSort != null && selectedSort.id != -1 ? false : true,
      selectedSort:
          selectedSort != null && selectedSort.id != -1 ? selectedSort : null,
      onSortSelected: (value) {
        _bloc.add(
          GetSortedDelivrablesEvent(
            sort: value,
          ),
        );
        _isFirst = false;
      },
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showFilterBottomSheet(
      context: context,
      onFilterSelected: (Filter filter) {
        _filter = filter;
        _bloc.add(FilterDelivrablesEvent(filter: filter));
      },
      onReset: () {
        Navigator.pop(context);
        _filter = null;
        _bloc.add(GetDelivrablesEvent(
          pageSize: _pageSize,
          skip: 0,
        ));
      },
      saveFilter: _filter,
    );
  }
}
