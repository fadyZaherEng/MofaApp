import 'package:flutter/material.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:mofa/src/core/utils/constants.dart';
import 'package:mofa/src/di/data_layer_injector.dart';
import 'package:mofa/src/domain/usecase/get_language_use_case.dart';
import 'package:mofa/src/presentation/widgets/status_widget.dart';

class BuildHeaderAppCard extends StatelessWidget {
  final String title;
  final Color statusColor;
  final String status;
  final String id;
  final String? strategy;
  final bool showStatus;
  final bool isProject;

  const BuildHeaderAppCard({
    super.key,
    required this.title,
    required this.statusColor,
    required this.status,
    required this.id,
    this.strategy,
    this.showStatus = true,
    this.isProject = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// Text Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Title text (no Expanded here)
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: ColorSchemes.black,
                        fontSize: title.split(" ").length > 3 ? 14 : 17,
                        fontWeight: Constants.fontWeightBold,
                      ),
                ),
                const SizedBox(height: 8),

                /// ID or Strategy
                if (strategy != null || id.isNotEmpty)
                  Text(
                    strategy != null
                        ? strategy!
                        : GetLanguageUseCase(injector())() == "ar"
                            ? "#$id"
                            : "$id#",
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: ColorSchemes.primary),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),

          /// Status Widget with constrained width
          if (showStatus)
            StatusWidget(
              statusColor: statusColor,
              statusMessage: status,
              isProject: isProject,
            ),
        ],
      ),
    );
  }
}
