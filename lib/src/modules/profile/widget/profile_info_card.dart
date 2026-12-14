import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_card.dart';
import 'package:hr_mobile/src/core/modules/core_ui/widget/app_detail_item.dart';
import 'package:hr_mobile/src/core/style/app_spacing.dart';
import 'package:hr_mobile/src/core/typography/app_text_style.dart';
import 'package:hr_mobile/src/core/utils/app_format_utils.dart';
import 'package:hr_mobile/src/modules/profile/model/profile_res.dart';

/// Read-only employee details.
class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({super.key, required this.profile});

  final ProfileRes profile;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final joinDate = profile.joinDate;
    final contact = profile.emergencyContact;
    final contactText = contact.name.isEmpty
        ? null
        : '${contact.name} (${contact.relation}) ${contact.phone}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(profile.fullName, style: AppTextStyle.headline),
        Text(
          [
            profile.position?.name,
            profile.department?.name,
          ].whereType<String>().join('  ·  '),
          style: AppTextStyle.body.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.md),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppDetailItem(
                label: 'profile.detail.employee_number'.tr(),
                value: profile.employeeNumber,
              ),
              AppDetailItem(
                label: 'profile.detail.manager'.tr(),
                value: profile.manager?.name,
              ),
              AppDetailItem(
                label: 'profile.detail.work_location'.tr(),
                value: profile.workLocations.map((l) => l.name).join(', '),
              ),
              AppDetailItem(
                label: 'profile.detail.employment_type'.tr(),
                value: 'profile.employment_type.${profile.employmentType}'.tr(),
              ),
              AppDetailItem(
                label: 'profile.detail.join_date'.tr(),
                value: joinDate == null
                    ? null
                    : AppFormatUtils.date(
                        AppFormatUtils.parseApiDate(joinDate),
                        context,
                      ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppDetailItem(
                label: 'profile.detail.email'.tr(),
                value: profile.email,
              ),
              AppDetailItem(
                label: 'profile.detail.phone'.tr(),
                value: profile.phone,
              ),
              AppDetailItem(
                label: 'profile.detail.address'.tr(),
                value: profile.address,
              ),
              AppDetailItem(
                label: 'profile.detail.emergency_contact'.tr(),
                value: contactText,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
