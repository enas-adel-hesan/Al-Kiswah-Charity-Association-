import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../bloc/volunteer/detection/cubit.dart';
import '../../../bloc/volunteer/detection/state.dart';
import '../../../widgets/apply_for_guarantee_widgets/custom_drop_down_filed_widget.dart';
import '../../../widgets/apply_for_guarantee_widgets/enter_info_widget.dart';
import '../../../widgets/auth_widgets/custom_text_filed_widget.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/datasources/local/lists_data.dart';

class FamilyInfoPage extends StatelessWidget {
  const FamilyInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetectionCubit, FamilyFormState>(
      builder: (context, state) {
        final cubit = context.read<DetectionCubit>();
        final familyInfo = state.familyInfo;

        return Form(
          key: cubit.formKeyFamilyInfo,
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
                      EnterInfo(text: "معلومات العائلة"),
                      const SizedBox(height: 16),

                      // العنوان
                      CustomTextField(
                        label: "رقم دفتر العائلة",
                        controller: cubit.familyBookNumberController,
                        validator: (val) => Validators.notEmpty(val),
                        onChanged: (val) => cubit.updateFamilyInfo(
                          familyInfo.copyWith(bookNum: val),
                        ),
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        label: "العنوان",
                        controller: cubit.familyAddressController,
                        validator: (val) => Validators.notEmpty(val),
                        onChanged: (val) => cubit.updateFamilyInfo(
                          familyInfo.copyWith(address: val),
                        ),
                      ),
                      const SizedBox(height: 16),
                      customDropDownField(
                        validator: (val) => Validators.notZero(val),
                        items: sectorItems,
                        value: familyInfo.sector,
                        hint: 'القطاع',
                        onChanged: (value) => cubit.updateFamilyInfo(
                          familyInfo.copyWith(sector: value),
                        ),
                      ),
                      customDropDownField(
                        validator: (val) => Validators.notEmpty(val),
                        items: housingTypeItems,
                        value: familyInfo.propertyType,
                        hint: 'نوع السكن',
                        onChanged: (value) => cubit.updateFamilyInfo(
                          familyInfo.copyWith(propertyType: value.toString()),
                        ),
                      ),
                      const SizedBox(height: 16),
                      customDropDownField(
                        validator: (val) => Validators.notEmpty(val),
                        items: housingConditionItems,
                        value: familyInfo.residenceCondition,
                        hint: 'حالة السكن',
                        onChanged: (value) => cubit.updateFamilyInfo(
                          familyInfo.copyWith(
                            residenceCondition: value.toString(),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      CustomTextField(
                        label: "الرقم الأرضي",
                        controller: cubit.landNumberController,
                        validator: (val) => Validators.validLandNum(val),
                        keyboardType: TextInputType.number,
                        onChanged: (val) => cubit.updateFamilyInfo(
                          familyInfo.copyWith(landNum: val),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // عدد الأطفال
                      CustomTextField(
                        label: "عدد الأطفال",
                        controller: cubit.familyChildrenNumController,
                        keyboardType: TextInputType.number,
                        validator: (val) =>
                            Validators.notZero(int.tryParse(val!)),
                        onChanged: (val) {
                          int num = int.tryParse(val) ?? 0;

                          cubit.updateNumberOfChildren(num);

                        },
                      ),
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
