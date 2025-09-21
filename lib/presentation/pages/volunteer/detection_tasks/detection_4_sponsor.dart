import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings/apply_for_voluntary_strings_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/datasources/local/lists_data.dart';
import '../../../bloc/volunteer/detection/cubit.dart';
import '../../../bloc/volunteer/detection/state.dart';
import '../../../widgets/apply_for_guarantee_widgets/custom_drop_down_filed_widget.dart';
import '../../../widgets/apply_for_guarantee_widgets/enter_info_widget.dart';
import '../../../widgets/auth_widgets/custom_text_filed_widget.dart';
import '../../../widgets/detections/yes_not_widget.dart';

class DetectionSponsor extends StatelessWidget {
  const DetectionSponsor({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetectionCubit, FamilyFormState>(
      builder: (context, state) {
        final cubit = context.read<DetectionCubit>();
        final sponsor = state.sponsor ?? const SponsorData();

        // إزالة "متوفى" من خيارات الحالة الصحية
        final healthStatusOptions = healthStatusItems
            .where((item) => item.value != 'متوفي')
            .toList();

        return Form(
          key: cubit.formKeySponsor,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EnterInfo(text: "بيانات المعيل"),
                      const SizedBox(height: 16),

                      // الاسم الكامل
                      CustomTextField(
                        label: "الاسم الكامل",
                        controller: cubit.sponsorNameController,
                        validator: (value) => Validators.notEmpty(value),
                        onChanged: (val) => cubit.updateSponsor(
                          sponsor.copyWith(fullName: val),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // الحالة الصحية
                      customDropDownField(
                        items: healthStatusOptions,
                        value: sponsor.healthStatus,
                        hint: 'الحالة الصحية للمعيل',
                        onChanged: (value) => cubit.updateSponsor(
                          sponsor.copyWith(healthStatus: value.toString()),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // الرقم الوطني
                      CustomTextField(
                        label: ApplyForVoluntaryStrings.nationalId,
                        controller: cubit.sponsorNationalIdController,
                        validator: (value) => Validators.notEmpty(value),
                        onChanged: (val) => cubit.updateSponsor(
                          sponsor.copyWith(nationalId: val),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // رقم الهاتف (اختياري)
                      CustomTextField(
                        label: "رقم الهاتف (اختياري)",
                        controller: cubit.sponsorPhoneController,
                        onChanged: (val) =>
                            cubit.updateSponsor(sponsor.copyWith(phone: val)),
                      ),
                      const SizedBox(height: 16),

                      // صلة القرابة بالعائلة
                      customDropDownField(
                        validator: (val) => Validators.notEmpty(val),
                        items: relationItems,
                        value: sponsor.relationToFamily,
                        hint: 'صلة القرابة بالعائلة',
                        onChanged: (value) => cubit.updateSponsor(
                          sponsor.copyWith(relationToFamily: value.toString()),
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
}
