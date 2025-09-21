import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_user/presentation/bloc/volunteer/detection/state.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings/apply_for_voluntary_strings_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/datasources/local/lists_data.dart';
import '../../../bloc/volunteer/detection/cubit.dart';
import '../../../widgets/apply_for_guarantee_widgets/custom_drop_down_filed_widget.dart';
import '../../../widgets/apply_for_guarantee_widgets/enter_info_widget.dart';
import '../../../widgets/auth_widgets/custom_text_filed_widget.dart';
import '../../../widgets/detections/yes_not_widget.dart';

class Detection2Father extends StatelessWidget {
  const Detection2Father({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DetectionCubit>();

    return Form(
      key: cubit.formKeyFather,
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
                        EnterInfo(text: "بيانات الأب"),
                        const SizedBox(height: 16),

                        // الاسم الكامل
                        CustomTextField(
                          label: ApplyForVoluntaryStrings.fatherName,
                          controller: cubit.fatherNameController,
                          validator: (value) => Validators.notEmpty(value),
                          onChanged: (val) {
                            final updatedFather = cubit.state.father.copyWith(
                              fullName: val,
                              //  updateFullName: true,
                            );
                            cubit.updateFather(updatedFather);
                          },
                        ),
                        const SizedBox(height: 16),

                        // الرقم الوطني
                        CustomTextField(
                          label: ApplyForVoluntaryStrings.nationalId,
                          controller: cubit.fatherNationalIdController,
                          keyboardType: TextInputType.number,
                          validator: (value) => Validators.notEmpty(value),
                          onChanged: (val) {
                            final updatedFather = cubit.state.father.copyWith(
                              nationalId: val,
                              //   updateNationalId: true,
                            );
                            cubit.updateFather(updatedFather);
                          },
                        ),
                        const SizedBox(height: 16),

                        // الحالة الصحية
                        BlocSelector<DetectionCubit, FamilyFormState, String?>(
                          selector: (state) => state.father.healthStatus,
                          builder: (context, healthStatus) {
                            return customDropDownField(
                              validator: (value) => Validators.notEmpty(value),
                              items: healthStatusItems,
                              value: healthStatus,
                              hint: 'الحالة الصحية للأب',
                              onChanged: (value) {
                              final updatedFather = cubit.state.father
                                  .copyWith(
                                healthStatus: value.toString(),
                                //  updateHealthStatus: true,
                              );

                              if (value == 'متوفي') {
                                cubit.updateFather(
                                  updatedFather.copyWith(
                                    socialStatus: null,
                                    isGuardian: false,
                                    isSponsor: false,
                                  ),
                                );
                              } else {
                                cubit.updateFather(
                                  updatedFather.copyWith(
                                    deathReason: null,
                                    //   updateDeathReason: true,
                                  ),
                                );
                              }
                            },

                            );
                          },
                        ),
                        const SizedBox(height: 16),

                        // الحقول الفرعية حسب الحالة الصحية
                        BlocBuilder<DetectionCubit, FamilyFormState>(
                          builder: (context, state) {
                            final father = state.father;

                            //..............................................

                            //............................................

                            if (father.healthStatus != 'متوفي') {
                              return Column(
                                children: [
                                  if (!(state.mother.isGuardian ?? false))
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        EnterInfo(text: "هل الأب هو الوصي؟"),
                                        YesNoChips(
                                          choice: father.isGuardian,
                                          onChanged: (val) {
                                            final updatedFather = father
                                                .copyWith(
                                                  isGuardian: val,
                                                  //updateIsGuardian: true,
                                                );
                                            cubit.updateFather(updatedFather);
                                          },
                                        ),
                                        const SizedBox(height: 16),
                                      ],
                                    ),
                                  if (!(state.mother.isSponsor ?? false))
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        EnterInfo(text: "هل الأب هو المعيل؟"),
                                        YesNoChips(
                                          choice: father.isSponsor,
                                          onChanged: (val) {
                                            final updatedFather = father
                                                .copyWith(
                                                  isSponsor: val,
                                                  //updateIsSponsor: true,
                                                );
                                            cubit.updateFather(updatedFather);
                                          },
                                        ),
                                      ],
                                    ),
                                ],
                              );
                            } else if (father.healthStatus == 'متوفي') {
                              return customDropDownField(
                                validator: (value)=>Validators.notEmpty(value),
                                items: deathReasonItems,
                                value: father.deathReason,
                                hint: 'سبب الوفاة',
                                onChanged: (value) {
                                  final updatedFather = father.copyWith(
                                    deathReason: value.toString(),
                                    //updateDeathReason: true,
                                  );
                                  cubit.updateFather(updatedFather);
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
