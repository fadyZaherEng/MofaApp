import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mofa/generated/l10n.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:mofa/src/core/base/widget/base_stateful_widget.dart';
import 'package:mofa/src/core/resources/image_paths.dart';
import 'package:mofa/src/core/utils/constants.dart';
import 'package:mofa/src/core/utils/format_date.dart';
import 'package:mofa/src/core/utils/show_massage_dialog_widget.dart';
import 'package:mofa/src/core/utils/show_sort_bottom_sheet.dart';
import 'package:mofa/src/domain/entities/home/challenges.dart';
import 'package:mofa/src/domain/entities/home/land_mark.dart';
import 'package:mofa/src/domain/entities/home/out_put.dart';
import 'package:mofa/src/domain/entities/home/project.dart';
import 'package:mofa/src/domain/entities/home/project_details.dart';
import 'package:mofa/src/domain/entities/home/risks.dart';
import 'package:mofa/src/domain/entities/home/work_flow_history_list.dart';
import 'package:mofa/src/domain/entities/shared/steps.dart';
import 'package:mofa/src/presentation/blocs/project_details/project_details_bloc.dart';
import 'package:mofa/src/presentation/screens/project_detaills/skeleton/project_skeleton.dart';
import 'package:mofa/src/presentation/screens/project_detaills/widgets/time_line_item_widget.dart';
import 'package:mofa/src/presentation/widgets/challenges_card_widget.dart';
import 'package:mofa/src/presentation/screens/project_detaills/widgets/information_card_widget.dart';
import 'package:mofa/src/presentation/widgets/build_app_bar_widget.dart';
import 'package:mofa/src/presentation/widgets/custom_empty_list_widget.dart';
import 'package:mofa/src/presentation/widgets/landmark_card_widget.dart';
import 'package:mofa/src/presentation/widgets/output_card_widget.dart';
import 'package:mofa/src/presentation/widgets/risks_card_widget.dart';
import 'package:mofa/src/presentation/widgets/steps_widget.dart';

class ProjectDetailsScreen extends BaseStatefulWidget {
  final String projectId;

  const ProjectDetailsScreen({
    super.key,
    required this.projectId,
  });

  @override
  BaseState<ProjectDetailsScreen> baseCreateState() =>
      _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends BaseState<ProjectDetailsScreen> {
  ProjectDetailsBloc get _bloc => BlocProvider.of<ProjectDetailsBloc>(context);
  final List<Project> _information = [];
  final List<OutPut> _output = [];
  final List<Landmark> _landmarks = [];
  final List<Risks> _risks = [];
  final List<Challenges> _challenges = [];
  int _selectedId = 0;
  ProjectDetails _projectDetails = const ProjectDetails();
  bool _isFirst = true;

  @override
  void initState() {
    _bloc.add(GetProjectDetailsEvent(projectId: widget.projectId));
    super.initState();
  }

  @override
  Widget baseBuild(BuildContext context) {
    return BlocConsumer<ProjectDetailsBloc, ProjectDetailsState>(
      listener: (context, state) {
        if (state is ProjectDetailsSuccessState) {
          _information.clear();
          _information.addAll([state.projectDetails.project]);
          _output.clear();
          _output.addAll(state.projectDetails.deliverables);
          _landmarks.clear();
          _landmarks.addAll(state.projectDetails.milestones);
          _risks.clear();
          _risks.addAll(state.projectDetails.risks);
          _challenges.clear();
          _challenges.addAll(state.projectDetails.issues);
          _projectDetails = state.projectDetails;
        } else if (state is ProjectDetailsErrorState) {
          _showMessageDialog(message: state.message, icon: ImagePaths.error);
        }
      },
      builder: (context, state) {
        if (state is ProjectDetailsLoadingState) {
          return const ProjectDetailsSkeleton();
        }
        return Scaffold(
          appBar: buildAppBarWidget(
            context,
            title: _projectDetails.project.title,
            isHaveBackButton: true,
            centredTitle: false,
            onBackButtonPressed: () => Navigator.pop(context),
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Expanded(
                child: StepsWidget(
                  isBackgroundColor: false,
                  backgroundColor: ColorSchemes.secondary,
                  isStepBackgroundColor: false,
                  height: 60,
                  isAnotherSpace: false,
                  onSortTapped: () => _showSortBottomSheet(context),
                  steps: [
                    Steps(id: 0, name: S.of(context).information),
                    Steps(id: 1, name: S.of(context).output),
                    Steps(id: 2, name: S.of(context).landmarks),
                    Steps(id: 3, name: S.of(context).risks),
                    Steps(id: 4, name: S.of(context).challenges),
                    Steps(id: 5, name: S.of(context).workFlowHistory),
                  ],
                  pages: [
                    _buildInformationWidget(),
                    _buildOutputWidget(),
                    _buildLandmarksWidget(),
                    _buildRisksWidget(),
                    _buildChallengesWidget(),
                    TimelineWidget(
                      historyList: _projectDetails.project.workflowHistoryList,
                    ),
                    // _buildNotesWidget(),
                  ],
                  onStepTapped: (int id) {
                    setState(() {
                      _selectedId = id;
                    });
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOptionWidget({
    required String title,
    required String image,
    required void Function() onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 85,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: ColorSchemes.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: ColorSchemes.border, width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              image,
              width: 24,
              height: 24,
              fit: BoxFit.scaleDown,
              color: ColorSchemes.black,
            ),
            const SizedBox(width: 4),
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: ColorSchemes.black),
            ),
          ],
        ),
      ),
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

  void _showSortBottomSheet(BuildContext context) {
    showSortsBottomSheet(
      context: context,
      isFirst: _isFirst,
      onSortSelected: (value) {
        setState(() {
          _isFirst = false;
        });
      },
    );
  }

  Widget _buildInformationWidget() {
    if (_information.isEmpty) {
      return CustomEmptyListWidget(
        imagePath: ImagePaths.emptyProject,
        text: S.of(context).noRecordFound,
      );
    }
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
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
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) => InformationCardWidget(
                information: _information[index],
                onTap: (information) {},
              ),
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemCount: _information.length,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildOutputWidget() {
    if (_output.isEmpty) return const SizedBox.shrink();
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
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
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) => OutPutCardWidget(
                output: _output[index],
                onTap: (output) {},
              ),
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemCount: _output.length,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildLandmarksWidget() {
    if (_landmarks.isEmpty) {
      return CustomEmptyListWidget(
        imagePath: ImagePaths.emptyProject,
        text: S.of(context).noRecordFound,
      );
    }
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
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
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) => LandmarkCardWidget(
                landmark: _landmarks[index],
                onTap: (landmark) {},
              ),
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemCount: _landmarks.length,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildRisksWidget() {
    if (_risks.isEmpty) {
      return CustomEmptyListWidget(
        imagePath: ImagePaths.emptyProject,
        text: S.of(context).noRecordFound,
      );
    }
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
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
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) => RisksCardWidget(
                risks: _risks[index],
                onTap: (risk) {},
              ),
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemCount: _risks.length,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildChallengesWidget() {
    if (_challenges.isEmpty) {
      return CustomEmptyListWidget(
        imagePath: ImagePaths.emptyProject,
        text: S.of(context).noRecordFound,
      );
    }
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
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
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) => ChallengesCardWidget(
                challenge: _challenges[index],
                onTap: (challenge) {},
              ),
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemCount: _challenges.length,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildNotesWidget() {
    if (_projectDetails.project.assumption.isEmpty) return const SizedBox();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: const BoxDecoration(
        color: ColorSchemes.secondary,
        boxShadow: [
          BoxShadow(
            color: ColorSchemes.projectBackground,
            offset: Offset(0, 4),
            blurRadius: 1,
            spreadRadius: 24,
          ),
        ],
      ),
      child: Text(
        _projectDetails.project.assumption,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: ColorSchemes.black,
              fontWeight: Constants.fontWeightSemiBold,
            ),
      ),
    );
  }
}

class TimelineWidget extends StatelessWidget {
  final List<WorkFlowHistoryList> historyList;

  const TimelineWidget({super.key, required this.historyList});

  @override
  Widget build(BuildContext context) {
    final items =
        historyList.map((e) => TimelineItem.fromWorkFlowHistory(e)).toList();
    if (items.isEmpty) {
      return CustomEmptyListWidget(
        imagePath: ImagePaths.emptyProject,
        text: S.of(context).noRecordFound,
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        return TimeLineItemWidget(
          timeLine: item,
          isLastItem: index == items.length - 1,
        );
      },
    );
  }
}
