import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/strings/apply_for_voluntary_strings_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/datasources/local/lists_data.dart';
import '../../../bloc/volunteer/detection/cubit.dart';
import '../../../bloc/volunteer/detection/state.dart';
import '../../../widgets/apply_for_guarantee_widgets/custom_drop_down_filed_widget.dart';
import '../../../widgets/apply_for_guarantee_widgets/enter_info_widget.dart';
import '../../../widgets/auth_widgets/custom_text_filed_widget.dart';
import '../../../widgets/detections/yes_not_widget.dart';

class DetectionGuardian extends StatelessWidget {
  const DetectionGuardian({super.key});

  @override
  Widget build(BuildContext context) {
    final filteredHealthStatusItems = familyHealthStatusItems.where((item) => item.value != 'متوفي').toList();
    return BlocBuilder<DetectionCubit, FamilyFormState>(
      builder: (context, state) {
        final cubit = context.read<DetectionCubit>();
        final guardian = state.guardian ?? const GuardianData();
        final sponsor = state.sponsor ?? const SponsorData();

        return Form(
          key: cubit.formKeyGuardian,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              children: [
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) => SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: constraints.maxHeight),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            EnterInfo(text: "بيانات الوصي"),
                            const SizedBox(height: 16),

                            // الاسم الكامل
                            // CustomTextField(
                            //   label: "الاسم الكامل",
                            //   controller: cubit.guardianNameController,
                            //   validator: (value) => Validators.notEmpty(value),
                            //   onChanged: (val) => cubit.updateGuardian(
                            //     guardian.copyWith(fullName: val),
                            //   ),
                            // ),
                            const SizedBox(height: 16),

                            // الرقم الوطني
                            CustomTextField(
                              label: ApplyForVoluntaryStrings.nationalId,
                              controller: cubit.guardianNationalIdController,
                              keyboardType: TextInputType.number,
                              validator: (value) => Validators.notEmpty(value),
                              onChanged: (val) => cubit.updateGuardian(
                                guardian.copyWith(nationalId: val),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // صلة القرابة بالعائلة
                            customDropDownField(
                              items: relationItems,
                              value: guardian.relationToFamily,
                              hint: 'صلة القرابة بالعائلة',
                              onChanged: (value) => cubit.updateGuardian(
                                guardian.copyWith(relationToFamily: value.toString()),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // الحالة الصحية
                            customDropDownField(
                              items: filteredHealthStatusItems,
                              value: guardian.healthStatus,
                              hint: 'الحالة الصحية',
                              onChanged: (value) {
                                cubit.updateGuardian(
                                  guardian.copyWith(healthStatus: value.toString()),
                                );
                              },
                            ),
                            const SizedBox(height: 16),

                            // الحقول الفرعية حسب الحالة
                            if (state.showIsGuardianSponsor) ...[
                              EnterInfo(text: "هل الوصي هو المعيل؟"),
                              const SizedBox(height: 8),
                              YesNoChips(
                                choice: guardian.isSponsor,
                                onChanged: (val) => cubit.updateGuardian(
                                  guardian.copyWith(isSponsor: val),
                                ),
                              ),
                              const SizedBox(height: 16),

                              if (guardian.isSponsor == false && state.showIsThereSponsor) ...[
                                EnterInfo(text: "هل يوجد معيل للعائلة؟"),
                                const SizedBox(height: 8),
                                YesNoChips(
                                  choice: sponsor.isSponsor,
                                  onChanged: (val) => cubit.updateSponsor(
                                    sponsor.copyWith(isSponsor: val),
                                  ),
                                ),
                                const SizedBox(height: 16),
                              ],
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
