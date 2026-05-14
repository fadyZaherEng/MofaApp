import 'package:flutter/material.dart';
import 'package:mofa/generated/l10n.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:mofa/src/core/resources/image_paths.dart';
import 'package:mofa/src/core/utils/convert_date_format.dart';
import 'package:mofa/src/core/utils/extensions/color_extension.dart';
import 'package:mofa/src/core/utils/format_date.dart';
import 'package:mofa/src/di/data_layer_injector.dart';
import 'package:mofa/src/domain/entities/home/form_approval.dart';
import 'package:mofa/src/domain/usecase/get_language_use_case.dart';
import 'package:mofa/src/presentation/widgets/build_header_app_card.dart';
import 'package:mofa/src/presentation/widgets/build_user_and_department_card_widget.dart';
import 'package:mofa/src/presentation/widgets/custom_button_with_prefix_icon_widget.dart';

class AgreementsCurrentCardWidget extends StatelessWidget {
  final FormApproval agreement;
  final void Function(FormApproval) onTap;
  final void Function(ActionsList) onAcceptTap;

  const AgreementsCurrentCardWidget({
    super.key,
    required this.agreement,
    required this.onTap,
    required this.onAcceptTap,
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
              status: agreement.status.toString(),
              id: agreement.id,
              showStatus: false,
            ),
            const SizedBox(height: 12),
            Container(height: 0.75, color: ColorSchemes.border),
            const SizedBox(height: 12),
            BuildUserAndDepartmentCardWidget(
              name: agreement.projectName,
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
      child: SizedBox(
        height: 48,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: agreement.actionsList
                .map(
                  (e) => Row(
                    children: [
                      CustomButtonWithPrefixIconWidget(
                        onTap: () => onAcceptTap(e),
                        text: GetLanguageUseCase(injector())() == 'en'
                            ? e.nameEn
                            : e.nameAr,
                        backgroundColor: e.backgroundColor.toColor(),
                        textColor: e.color.toColor(),
                        svgIcon: ImagePaths.approveNew,
                      ),
                      const SizedBox(width: 16),
                    ],
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}
