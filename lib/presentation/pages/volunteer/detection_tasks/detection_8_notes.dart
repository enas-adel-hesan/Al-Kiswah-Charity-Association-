import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings/apply_for_voluntary_strings_manager.dart';
import '../../../../core/utils/validators.dart';
import '../../../bloc/volunteer/detection/cubit.dart';
import '../../../bloc/volunteer/detection/state.dart';
import '../../../widgets/auth_widgets/custom_text_filed_widget.dart';
import '../../../widgets/apply_for_guarantee_widgets/enter_info_widget.dart';

class FamilyNotesPage extends StatelessWidget {
  const FamilyNotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetectionCubit, FamilyFormState>(
      builder: (context, state) {
        final cubit = context.read<DetectionCubit>();
        final familyInfo = state.familyInfo ?? const FamilyInfo();

        return Form(
          key: cubit.formKeyNotesFamilyInfo,
          // يمكنك إنشاء formKey جديد إذا أردت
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
                      const EnterInfo(text: "ملاحظات عن العائلة"),
                      const SizedBox(height: 16),

                      // ملاحظات عامة
                      SizedBox(
                        height: 250,
                        child: CustomTextField(
                          label: "",
                          controller: cubit.familyNotesController,
                          maxLines: 10,

                          validator: (value) => Validators.notEmpty(value),
                          // اختياري، يمكن إضافة تحقق إذا أردت
                          onChanged: (val) => cubit.updateFamilyInfo(
                            familyInfo.copyWith(notes: val),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // ملاحظات عن العقار / المنزل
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
