import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mofa/generated/l10n.dart';
import 'package:mofa/src/config/routes/routes_manager.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:mofa/src/core/base/widget/base_stateful_widget.dart';
import 'package:mofa/src/core/resources/image_paths.dart';
import 'package:mofa/src/core/utils/extensions/color_extension.dart';
import 'package:mofa/src/core/utils/show_massage_dialog_widget.dart';
import 'package:mofa/src/core/utils/summaries.dart';
import 'package:mofa/src/di/data_layer_injector.dart';
import 'package:mofa/src/domain/entities/home/home_static.dart';
import 'package:mofa/src/domain/entities/home/home_statics_item.dart';
import 'package:mofa/src/domain/entities/shared/chart_graph.dart';
import 'package:mofa/src/domain/entities/login/user.dart';
import 'package:mofa/src/domain/usecase/login/get_username_use_case.dart';
import 'package:mofa/src/presentation/blocs/home/home_bloc.dart';
import 'package:mofa/src/presentation/screens/home/skeleton/home_skeleton.dart';
import 'package:mofa/src/presentation/screens/home/widgets/home_details_widget.dart';
import 'package:mofa/src/presentation/screens/home/widgets/home_header_section.dart';
import 'package:mofa/src/presentation/screens/home/widgets/kpi_widgets.dart';
import 'package:mofa/src/presentation/widgets/circle_chart_full_widget.dart';
import 'package:mofa/src/presentation/widgets/circle_chart_half_without_legend_widget.dart';

class HomeScreen extends BaseStatefulWidget {
  const HomeScreen({super.key});

  @override
  BaseState<HomeScreen> baseCreateState() => _HomeScreenState();
}

class _HomeScreenState extends BaseState<HomeScreen> {
  List<HomeStatistics> _statistics = [];

  HomeBloc get _bloc => BlocProvider.of<HomeBloc>(context);

  @override
  void initState() {
    super.initState();
    _bloc.add(GetSummariesEvent());
  }

  @override
  Widget baseBuild(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state is GetSummariesSuccessState) {
          _statistics = state.statistics;
        } else if (state is GetSummariesErrorState) {
          _showMessageDialog(
            message: state.message,
            icon: ImagePaths.warning,
          );
        }
      },
      builder: (context, state) {
        if (state is GetSummariesLoadingState) {
          return const HomeSkeleton();
        }
        return RefreshIndicator(
          onRefresh: () async => _bloc.add(GetSummariesEvent()),
          child: Scaffold(
            body: SingleChildScrollView(
              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: HomeHeaderSection(
                        user: User(
                          id: 1,
                          name: "Fady Zaher",
                          image: "",
                          email: GetUserNameUseCase(injector())(),
                        ),
                        notificationCount: 0,
                        onNotificationTapped: () {},
                        onTapImageProfile: (image) {},
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      decoration:
                          const BoxDecoration(color: ColorSchemes.secondary),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 16,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.of(context).summaries,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    color: ColorSchemes.black,
                                    fontSize: 18,
                                  ),
                            ),
                            const SizedBox(height: 16),
                            if (_statistics.isNotEmpty)
                              SizedBox(
                                height: 218,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: _statistics.length,
                                  shrinkWrap: true,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(width: 12),
                                  itemBuilder: (context, index) {
                                    return Container(
                                      height: 218,
                                      width: _getWidth(),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                      ),
                                      decoration: const BoxDecoration(
                                        color: ColorSchemes.white,
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(12),
                                        ),
                                      ),
                                      child: _getWidget(index),
                                    );
                                  },
                                ),
                              ),
                            const SizedBox(height: 16),
                            Text(S.of(context).details,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      color: ColorSchemes.black,
                                      fontSize: 18,
                                    )),
                            const SizedBox(height: 16),
                            HomeDetailsWidget(
                              onTapChallenges: () {
                                Navigator.pushNamed(
                                  context,
                                  Routes.challengesScreen,
                                  arguments: {"isShowBackButton": true},
                                );
                              },
                              onTapProject: () {
                                Navigator.pushNamed(
                                  context,
                                  Routes.projectsScreen,
                                  arguments: {"isShowBackButton": true},
                                );
                              },
                              onTapRisks: () {
                                Navigator.pushNamed(
                                  context,
                                  Routes.risksScreen,
                                  arguments: {"isShowBackButton": true},
                                );
                              },
                              onTapStrategy: () {
                                Navigator.pushNamed(
                                  context,
                                  Routes.strategyScreen,
                                );
                              },
                            ),
                            const SizedBox(height: 120),
                          ],
                        ),
                      ),
                    ),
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

  double _getWidth() {
    return MediaQuery.of(context).size.width > 400
        ? MediaQuery.of(context).size.width * 0.81
        : MediaQuery.of(context).size.width * 0.845;
  }

  double _getCount(List<HomeStaticsItem> items) {
    double count = 0;
    for (var element in items) {
      count += element.count;
    }
    return count;
  }

  Widget _getWidget(int index) {
    HomeStatistics item = _statistics[index];
    switch (parseSummary(item.title)) {
      case Summaries.Milestones:
        return CircleChartHalfWithoutLegendWidget(
          chartGraph: _statistics[index]
              .items
              .map((e) =>
                  ChartGraph(x: e.label, y: e.count, color: e.color.toColor()))
              .toList(),
          titleText:
              "${_statistics[index].title} (${_getCount(_statistics[index].items).toInt()})",
        );
      case Summaries.Approvals:
        return KPIWidgets(homeStatistics: _statistics[index], isKPI: false);
      case Summaries.KPIs:
        return KPIWidgets(homeStatistics: _statistics[index], isKPI: true);
      case Summaries.Tasks:
        return CircleChartFullWidget(
          chartGraph: _statistics[index]
              .items
              .map((e) =>
                  ChartGraph(x: e.label, y: e.count, color: e.color.toColor()))
              .toList(),
          titleText:
              "${_statistics[index].title} (${_getCount(_statistics[index].items).toInt()})",
        );
      default:
        return CircleChartHalfWithoutLegendWidget(
          chartGraph: _statistics[index]
              .items
              .map((e) =>
                  ChartGraph(x: e.label, y: e.count, color: e.color.toColor()))
              .toList(),
          titleText:
              "${_statistics[index].title} (${_getCount(_statistics[index].items).toInt()})",
        );
    }
  }
}
