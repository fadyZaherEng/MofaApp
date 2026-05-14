import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mofa/generated/l10n.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:mofa/src/core/resources/image_paths.dart';

class HomeDetailsWidget extends StatelessWidget {
  final void Function() onTapStrategy;
  final void Function() onTapProject;
  final void Function() onTapRisks;
  final void Function() onTapChallenges;

  const HomeDetailsWidget({
    super.key,
    required this.onTapStrategy,
    required this.onTapProject,
    required this.onTapRisks,
    required this.onTapChallenges,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: _buildItemWidget(
                title: S.of(context).strategies,
                path: ImagePaths.homeStrategies,
                color: ColorSchemes.primary,
                context: context,
                onTap: onTapStrategy,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildItemWidget(
                title: S.of(context).projects,
                path: ImagePaths.homeProjects,
                color: ColorSchemes.blue,
                context: context,
                onTap: onTapProject,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: _buildItemWidget(
                title: S.of(context).risks,
                path: ImagePaths.homeRisk,
                color: ColorSchemes.yellow,
                context: context,
                onTap: onTapRisks,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildItemWidget(
                title: S.of(context).challenges,
                path: ImagePaths.homeChallenges,
                color: ColorSchemes.purple,
                context: context,
                onTap: onTapChallenges,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildItemWidget({
    required String title,
    required String path,
    required Color color,
    required BuildContext context,
    required void Function() onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 104,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: ColorSchemes.white,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    path,
                    width: 24,
                    height: 24,
                    fit: BoxFit.scaleDown,
                    color: color,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: ColorSchemes.white, fontSize: 15),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
