import 'package:flutter/material.dart';
import 'package:mofa/generated/l10n.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:mofa/src/core/resources/image_paths.dart';
import 'package:mofa/src/core/utils/convert_date_format.dart';
import 'package:mofa/src/core/utils/format_date.dart';
import 'package:mofa/src/domain/entities/home/task_update_approval.dart';
import 'package:mofa/src/presentation/widgets/build_header_app_card.dart';
import 'package:mofa/src/presentation/widgets/build_user_and_department_card_widget.dart';
import 'package:mofa/src/presentation/widgets/custom_button_with_prefix_icon_widget.dart';

class AgreementsPreviousCardWidget extends StatelessWidget {
  final TaskUpdateApproval agreement;
  final void Function(TaskUpdateApproval) onTap;
  final void Function(TaskUpdateApproval) onAcceptTap;
  final void Function(TaskUpdateApproval) onDeclineTap;

  const AgreementsPreviousCardWidget({
    super.key,
    required this.agreement,
    required this.onTap,
    required this.onAcceptTap,
    required this.onDeclineTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(agreement),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ColorSchemes.border, width: 0.75),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            BuildHeaderAppCard(
              title: agreement.projectName,
              statusColor: ColorSchemes.primary,
              status: agreement.taskStatusStr,
              id: agreement.id,
             ),
            const SizedBox(height: 12),
            Container(height: 0.75, color: ColorSchemes.border),
            const SizedBox(height: 12),
            BuildUserAndDepartmentCardWidget(
              name: agreement.taskName,
              label: S.of(context).creationDate,
              value: formatDate(agreement.creationDate.isEmpty
                  ? DateTime.now().toString()
                  : agreement.creationDate),
            ),
            const SizedBox(height: 12),
            Container(height: 0.75, color: ColorSchemes.border),
            const SizedBox(height: 12),
            _buildButtonsOptions(context),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildButtonsOptions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: CustomButtonWithPrefixIconWidget(
              onTap: () => onAcceptTap(agreement),
              text: S.of(context).accept,
              backgroundColor: ColorSchemes.primary,
              svgIcon: ImagePaths.approveNew,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: CustomButtonWithPrefixIconWidget(
              onTap: () => onDeclineTap(agreement),
              text: S.of(context).decline,
              backgroundColor: ColorSchemes.secondary,
              svgIcon: ImagePaths.cancelDelete,
              iconColor: ColorSchemes.red,
              textColor: ColorSchemes.gray,
            ),
          )
        ],
      ),
    );
  }
}
