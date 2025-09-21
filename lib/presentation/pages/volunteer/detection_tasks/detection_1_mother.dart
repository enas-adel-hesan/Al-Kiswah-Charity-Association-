import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_user/presentation/bloc/volunteer/detection/state.dart';
import '../../../../core/constants/strings/apply_for_voluntary_strings_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/datasources/local/lists_data.dart';
import '../../../bloc/volunteer/detection/cubit.dart';
import '../../../widgets/apply_for_guarantee_widgets/custom_drop_down_filed_widget.dart';
import '../../../widgets/apply_for_guarantee_widgets/enter_info_widget.dart';
import '../../../widgets/auth_widgets/custom_text_filed_widget.dart';
import '../../../widgets/detections/yes_not_widget.dart';

class Detection1Mother extends StatelessWidget {
  const Detection1Mother({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DetectionCubit>();

    return Form(
      key: cubit.formKeyMother,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        EnterInfo(text: "بيانات الأم"),
                        const SizedBox(height: 16),

                        // الاسم الكامل
                        CustomTextField(
                          label: ApplyForVoluntaryStrings.motherName,
                          controller: cubit.motherNameController,
                          validator: (value) => Validators.validateName(value),
                          onChanged: (val) {
                            final updatedMother = cubit.state.mother.copyWith(
                              fullName: val,
                              //updateFullName: true,
                            );
                            cubit.updateMother(updatedMother);
                          },
                        ),
                        const SizedBox(height: 16),

                        // الرقم الوطني
                        CustomTextField(
                          label: ApplyForVoluntaryStrings.nationalId,
                          keyboardType: TextInputType.number,
                          controller: cubit.motherNationalIdController,
                          validator: (value) => Validators.validId(value),
                          onChanged: (val) {
                            final updatedMother = cubit.state.mother.copyWith(
                              nationalId: val,
                              //updateNationalId: true,
                            );
                            cubit.updateMother(updatedMother);
                          },
                        ),
                        const SizedBox(height: 16),

                        // الحالة الصحية للأم
                        BlocSelector<DetectionCubit, FamilyFormState, String?>(
                          selector: (state) => state.mother.healthStatus,
                          builder: (context, healthStatus) {
                            return customDropDownField(
                              items: familyHealthStatusItems,
                              value: healthStatus,
                              hint: 'الحالة الصحية للأم',
                              validator: (value) => Validators.notEmpty(value),
                              onChanged: (value) {
                                final updatedMother = cubit.state.mother
                                    .copyWith(
                                      healthStatus: value.toString(),
                                      //  updateHealthStatus: true,
                                    );

                                if (value == 'متوفي') {
                                  cubit.updateMother(
                                    updatedMother.copyWith(
                                      socialStatus: null,
                                      isGuardian: false,
                                      isSponsor: false,
                                    ),
                                  );
                                } else {
                                  cubit.updateMother(
                                    updatedMother.copyWith(
                                      deathReason: null,
                                      //   updateDeathReason: true,
                                    ),
                                  );
                                }
                              },
                            );
                          },
                        ),
                        const SizedBox(height: 24),

                        // الحقول الفرعية حسب الحالة الصحية
                        BlocBuilder<DetectionCubit, FamilyFormState>(
                          builder: (context, state) {
                            final mother = state.mother;

                            // إذا الأم على قيد الحياة
                            if (mother.healthStatus != 'متوفي') {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // الحالة الاجتماعية
                                  customDropDownField(
                                    items: motherSocialStateItems,
                                    value: mother.socialStatus,
                                    hint: 'الحالة الاجتماعية للأم',
                                    onChanged: (value) {
                                      final updatedMother = mother.copyWith(
                                        socialStatus: value.toString(),
                                        //updateSocialStatus: true,
                                      );
                                      cubit.updateMother(updatedMother);
                                    },
                                    validator: (value) =>
                                        Validators.notEmpty(value),
                                  ),
                                  const SizedBox(height: 16),

                                  // هل الأم وصي؟
                                  EnterInfo(text: "هل الأم هي الوصي؟"),
                                  YesNoChips(
                                    choice: mother.isGuardian,
                                    onChanged: (val) {
                                      final updatedMother = mother.copyWith(
                                        isGuardian: val,
                                        //updateIsGuardian: true,
                                      );
                                      cubit.updateMother(updatedMother);
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  // هل الأم المعيل؟
                                  EnterInfo(text: "هل الأم هي المعيل؟"),
                                  YesNoChips(
                                    choice: mother.isSponsor,
                                    onChanged: (val) {
                                      final updatedMother = mother.copyWith(
                                        isSponsor: val,
                                        //updateIsSponsor: true,
                                      );
                                      cubit.updateMother(updatedMother);
                                    },
                                  ),
                                  const SizedBox(height: 16),
                                ],
                              );
                            }
                            // إذا الأم متوفية
                            else if (mother.healthStatus == 'متوفي') {
                              return customDropDownField(
                                items: deathReasonItems,
                                value: mother.deathReason,
                                validator: (value) =>
                                    Validators.notEmpty(value),
                                hint: 'سبب الوفاة',
                                onChanged: (value) {
                                  final updatedMother = mother.copyWith(
                                    deathReason: value.toString(),
                                    //updateDeathReason: true,
                                  );
                                  cubit.updateMother(updatedMother);
                                },
                              );
                            }

                            return const SizedBox();
                          },
                        ),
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
  }
}
