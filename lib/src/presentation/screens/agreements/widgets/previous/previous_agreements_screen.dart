import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:mofa/generated/l10n.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:mofa/src/core/base/widget/base_stateful_widget.dart';
import 'package:mofa/src/core/resources/image_paths.dart';
import 'package:mofa/src/core/utils/show_comment_bottom_sheet.dart';
import 'package:mofa/src/core/utils/show_filter_bottom_sheet.dart';
import 'package:mofa/src/core/utils/show_massage_dialog_widget.dart';
import 'package:mofa/src/core/utils/show_sort_bottom_sheet.dart';
import 'package:mofa/src/data/sources/remote/mofa/more/request/request_task_update.dart';
import 'package:mofa/src/di/data_layer_injector.dart';
import 'package:mofa/src/domain/entities/home/task_update_approval.dart';
import 'package:mofa/src/domain/entities/shared/filter.dart';
import 'package:mofa/src/domain/entities/shared/sort.dart';
import 'package:mofa/src/domain/usecase/sort/get_sort_agreement_use_case.dart';
import 'package:mofa/src/presentation/blocs/agreements/agreements_bloc.dart';
import 'package:mofa/src/presentation/screens/agreements/skeleton/agreements_skeleton.dart';
import 'package:mofa/src/presentation/screens/agreements/widgets/previous/agreements_previous_card_widget.dart';
import 'package:mofa/src/presentation/widgets/build_options_props_widget.dart';
import 'package:mofa/src/presentation/widgets/custom_empty_list_widget.dart';
import 'package:mofa/src/presentation/widgets/search_text_field_widget.dart';

class PreviousAgreementsScreen extends BaseStatefulWidget {
  const PreviousAgreementsScreen({super.key});

  @override
  BaseState<PreviousAgreementsScreen> baseCreateState() =>
      _AgreementsScreenState();
}

class _AgreementsScreenState extends BaseState<PreviousAgreementsScreen> {
  final List<TaskUpdateApproval> _agreements = [];
  final TextEditingController controller = TextEditingController();

  AgreementBloc get _bloc => BlocProvider.of<AgreementBloc>(context);
  Filter? _filter;
  int _skip = 0;
  int _pageSize = 10;
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;
  bool _hasMore = true;
  bool _isFirst=true;

  @override
  void initState() {
    super.initState();
    _bloc.add(GetPreviousAgreementsEvent(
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
        _bloc.add(GetPreviousAgreementsEvent(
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
    return BlocConsumer<AgreementBloc, AgreementState>(
      listener: (context, state) {
        if (state is GetPreviousAgreementSuccessState) {
          _agreements.clear();
          _agreements.addAll(state.agreements);
        } else if (state is GetPreviousAgreementErrorState) {
          _showMessageDialog(
            message: state.errorMessage,
            icon: ImagePaths.warning,
          );
        } else if (state is SearchPreviousAgreementState) {
          if (_skip == 0) {
            _agreements.clear();
          }
          _agreements.addAll(state.agreements);
          _isLoadingMore = false;
          _hasMore = state.agreements.length ==
              _pageSize; // أقل من pageSize يعني مفيش بيانات تانية
        } else if (state is SortPreviousAgreementState) {
          _agreements.clear();
          _agreements.addAll(state.agreements);
        } else if (state is FilterPreviousAgreementsState) {
          _agreements.clear();
          _agreements.addAll(state.agreements);
        } else if (state is HandleTaskUpdateApprovalSuccessState) {
          _showMessageDialog(
            message: state.message,
            icon: ImagePaths.success,
          );
        } else if (state is HandleTaskUpdateApprovalErrorState) {
          _showMessageDialog(
            message: state.errorMessage,
            icon: ImagePaths.warning,
          );
        }
      },
      builder: (context, state) {
        return SafeArea(
          child: RefreshIndicator(
            onRefresh: () async {
              _bloc.add(GetPreviousAgreementsEvent(
                pageSize: _pageSize,
                skip: 0,
              ));
            },
            child: Scaffold(
              body: state is GetCurrentAgreementsLoadingState
                  ? const AgreementsSkeleton()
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
                                _bloc.add(
                                  SearchPreviousAgreementEvent(
                                    search: value,
                                  ),
                                );
                              },
                              onClear: () {
                                controller.clear();
                                _bloc.add(
                                    SearchPreviousAgreementEvent(search: ''));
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
                            _agreements.isEmpty
                                ? Center(
                                    child: InkWell(
                                      onTap: () => _bloc.add(
                                        GetPreviousAgreementsEvent(
                                          pageSize: _pageSize,
                                          skip: 0,
                                        ),
                                      ),
                                      child: Column(
                                        children: [
                                          const SizedBox(height: 70),
                                          CustomEmptyListWidget(
                                            imagePath: ImagePaths.emptyProject,
                                            text: S.of(context).noRecordFound,
                                          ),
                                        ],
                                      ),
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
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      scrollDirection: Axis.vertical,
                                      itemBuilder: (context, index) {
                                        if (index == _agreements.length&&_hasMore) {
                                          return const Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 16),
                                            child: Center(
                                              child: SpinKitDoubleBounce(
                                                color: ColorSchemes.primary,
                                              ),
                                            ),
                                          );
                                        }

                                        return AgreementsPreviousCardWidget(
                                          agreement: _agreements[index],
                                          onTap: (agreement) {},
                                          onAcceptTap: (agreement) {
                                            _showCommentBottomSheet(
                                              request: RequestTaskUpdate(
                                                comment: "",
                                                isApproved: true,
                                                taskId: agreement.taskId,
                                                recordId: agreement.requestId,
                                                wfTaskId: agreement.id,
                                              ),
                                              context: context,
                                              actionType: "approved",
                                            );
                                          },
                                          onDeclineTap: (agreement) {
                                            _showCommentBottomSheet(
                                              request: RequestTaskUpdate(
                                                comment: "",
                                                isApproved: false,
                                                taskId: agreement.taskId,
                                                recordId: agreement.requestId,
                                                wfTaskId: agreement.id,
                                              ),
                                              context: context,
                                              actionType: "declined",
                                            );
                                          },
                                        );
                                      },
                                      separatorBuilder: (_, __) =>
                                          const SizedBox(height: 8),
                                      itemCount: _agreements.length +
                                          (_hasMore ? 1 : 0),
                                    ),
                                  ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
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
    Sort? selectedSort = await GetSortAgreementUseCase(injector())();
    showSortsBottomSheet(
      context: context,
      isFirst: selectedSort != null && selectedSort.id != -1 ? false : true,
      selectedSort:
          selectedSort != null && selectedSort.id != -1 ? selectedSort : null,
      onSortSelected: (Sort value) {
        _bloc.add(GetSortedPreviousAgreementsEvent(sort: value));
        _isFirst = false;
      },
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showFilterBottomSheet(
      context: context,
      onFilterSelected: (Filter filter) {
        _filter = filter;
        _bloc.add(FilterPreviousAgreementsEvent(filter: filter));
      },
      onReset: () {
        Navigator.pop(context);
        _filter = null;
        _bloc.add(GetPreviousAgreementsEvent(
          pageSize: _pageSize,
          skip: 0,
        ));
      },
      saveFilter: _filter,
    );
  }

  void _showCommentBottomSheet({
    required BuildContext context,
    required RequestTaskUpdate request,
    required String actionType,
  }) {
    showCommentBottomSheet(
      context: context,
      onSend: (comment) {
        Navigator.pop(context);
        _bloc.add(
          HandleTaskUpdateApproval(
            request: RequestTaskUpdate(
              taskId: request.taskId,
              wfTaskId: request.wfTaskId,
              recordId: request.recordId,
              comment: comment,
              isApproved: request.isApproved,
            ),
            actionType: actionType,
          ),
        );
      },
    );
  }
}
