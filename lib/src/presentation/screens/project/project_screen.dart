import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:mofa/generated/l10n.dart';
import 'package:mofa/src/config/routes/routes_manager.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:mofa/src/core/base/widget/base_stateful_widget.dart';
import 'package:mofa/src/core/resources/image_paths.dart';
import 'package:mofa/src/core/utils/show_filter_bottom_sheet.dart';
import 'package:mofa/src/core/utils/show_massage_dialog_widget.dart';
import 'package:mofa/src/core/utils/show_sort_bottom_sheet.dart';
import 'package:mofa/src/di/data_layer_injector.dart';
import 'package:mofa/src/domain/entities/home/department.dart';
import 'package:mofa/src/domain/entities/home/project.dart';
import 'package:mofa/src/domain/entities/home/status_model.dart';
import 'package:mofa/src/domain/entities/shared/filter.dart';
import 'package:mofa/src/domain/entities/shared/sort.dart';
import 'package:mofa/src/domain/usecase/sort/get_sort_project_use_case.dart';
import 'package:mofa/src/presentation/blocs/project/project_bloc.dart';
import 'package:mofa/src/presentation/screens/project/skeleton/project_skeleton.dart';
import 'package:mofa/src/presentation/screens/project/widgets/project_card_widget.dart';
import 'package:mofa/src/presentation/widgets/build_app_bar_widget.dart';
import 'package:mofa/src/presentation/widgets/build_options_props_widget.dart';
import 'package:mofa/src/presentation/widgets/custom_empty_list_widget.dart';
import 'package:mofa/src/presentation/widgets/search_text_field_widget.dart';

class ProjectsScreen extends BaseStatefulWidget {
  final bool isShowBackButton;

  const ProjectsScreen({
    super.key,
    this.isShowBackButton = false,
  });

  @override
  BaseState<ProjectsScreen> baseCreateState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends BaseState<ProjectsScreen> {
  final List<Project> _projects = [];
  final TextEditingController controller = TextEditingController();

  ProjectBloc get _bloc => BlocProvider.of<ProjectBloc>(context);
  Filter? _filter;
  List<StatusModel> _status = [];
  List<Department> _departments = [];
  int _skip = 0;
  final int _pageSize = 10;
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;
  bool _hasMore = true;
  bool _isFirst=true;

  @override
  void initState() {
    _bloc.add(GetProjectsEvent(
      pageSize: _pageSize,
      skip: _skip,
      isStart: true,
    ));
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (!_isLoadingMore && _hasMore) {
        _isLoadingMore = true;
        _skip += _pageSize;
        _bloc.add(GetProjectsEvent(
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
    return BlocConsumer<ProjectBloc, ProjectState>(
      listener: (context, state) {
        if (state is GetProjectsSuccessState) {
          if (_skip == 0) {
            _projects.clear();
          }
          _projects.addAll(state.projects);
          _isLoadingMore = false;
          _hasMore = state.projects.length ==
              _pageSize; // أقل من pageSize يعني مفيش بيانات تانية
          _status = List.from(state.status);
          _departments = List.from(state.departments);
        } else if (state is GetProjectsErrorState) {
          _showMessageDialog(
            message: state.errorMessage,
            icon: ImagePaths.warning,
          );
        } else if (state is SearchProjectState) {
          if (_skip == 0) {
            _projects.clear();
          }
          _projects.addAll(state.projects);
          _isLoadingMore = false;
          _hasMore = state.projects.length ==
              _pageSize; // أقل من pageSize يعني مفيش بيانات تانية
        } else if (state is SortProjectState) {
          _projects.clear();
          _projects.addAll(state.projects);
          hideLoading();
        } else if (state is FilterProjectsState) {
          _projects.clear();
          _projects.addAll(state.projects);
        }
      },
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            _bloc.add(GetProjectsEvent(
              pageSize: _pageSize,
              skip: 0,
            ));
          },
          child: Scaffold(
            appBar: buildAppBarWidget(
              context,
              title: S.of(context).projects,
              isHaveBackButton: widget.isShowBackButton,
              centredTitle: !widget.isShowBackButton,
              onBackButtonPressed: () => Navigator.pop(context),
            ),
            body: state is GetProjectsSkeletonState
                ? const ProjectSkeleton()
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
                              _bloc.add(SearchProjectEvent(search: value));
                            },
                            onClear: () {
                              controller.clear();
                              _bloc.add(SearchProjectEvent(search: ''));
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
                          _projects.isEmpty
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
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    scrollDirection: Axis.vertical,
                                    itemBuilder: (context, index) {
                                      if (index == _projects.length &&
                                          _hasMore) {
                                        return const Padding(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 16,
                                          ),
                                          child: Center(
                                            child: SpinKitDoubleBounce(
                                              color: ColorSchemes.primary,
                                            ),
                                          ),
                                        );
                                      }

                                      return ProjectCardWidget(
                                        project: _projects[index],
                                        onTap: (project) {
                                          Navigator.pushNamed(
                                            context,
                                            Routes.projectDetails,
                                            arguments: {
                                              'projectId': project.id
                                            },
                                          );
                                        },
                                      );
                                    },
                                    separatorBuilder: (_, __) =>
                                        const SizedBox(height: 8),
                                    itemCount:
                                        _projects.length + (_hasMore ? 1 : 0),
                                  ),
                                ),
                          const SizedBox(height: 16),
                        ],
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
    Sort? selectedSort = await GetSortProjectUseCase(injector())();
    showSortsBottomSheet(
      context: context,
      isFirst: selectedSort != null && selectedSort.id != -1 ? false : true,
      selectedSort:
          selectedSort != null && selectedSort.id != -1 ? selectedSort : null,
      onSortSelected: (Sort value) {
        showLoading();
        _bloc.add(
          GetSortedProjectsEvent(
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
      status: _status,
      departments: _departments,
      onFilterSelected: (Filter filter) {
        _filter = filter;
        _bloc.add(FilterProjectsEvent(filter: filter));
      },
      onReset: () {
        Navigator.pop(context);
        _filter = null;
        _bloc.add(GetProjectsEvent(
          pageSize: _pageSize,
          skip: 0,
        ));
      },
      saveFilter: _filter,
    );
  }
}
