import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import '../../../bloc/volunteer/detection/cubit.dart';
import '../../../bloc/volunteer/detection/state.dart';
import '../../../widgets/apply_for_guarantee_widgets/enter_info_widget.dart';
import '../../../widgets/apply_for_voluntary_widgets/custom_date_picker.dart';
import '../../../widgets/auth_widgets/custom_text_filed_widget.dart';
import '../../../widgets/apply_for_guarantee_widgets/custom_drop_down_filed_widget.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/datasources/local/lists_data.dart';
import 'detection_7_files.dart';

class ChildrenInfoPage extends StatelessWidget {
  final int childIndex;

  const ChildrenInfoPage({super.key, required this.childIndex});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetectionCubit, FamilyFormState>(
      builder: (context, state) {
        final cubit = context.read<DetectionCubit>();
        final child = state.children[childIndex];

        // هل الطفل يدرس بحيث يظهر الصف الدراسي
        final isStudying =
            child.studyStatus == "مستمر في الدراسة" ||
            child.studyStatus == "راسب في صفه";
        final healthStatusOptions = healthStatusItems
            .where((item) => item.value != 'متوفي')
            .toList();

        // قائمة الصفوف للعرض فقط (بدون "لا يوجد")
        final gradeOptions = grades.toSet().toList();

        // قيمة الصف الحالية فقط إذا يدرس، وإلا null
        final selectedGrade = isStudying
            ? (gradeOptions.contains(child.schoolGrade)
                  ? child.schoolGrade
                  : null)
            : null;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Form(
              key: cubit.childrenFormKeys[childIndex],
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EnterInfo(text: "بيانات الطفل رقم ${childIndex + 1}"),
                      const SizedBox(height: 16),

                      // الاسم الكامل
                      CustomTextField(
                        label: "الاسم الكامل",

                        controller: cubit.childrenNameControllers[childIndex],
                        validator: (val) => Validators.notEmpty(val),
                        onChanged: (val) => cubit.updateChild(
                          childIndex,
                          child.copyWith(fullName: val),
                        ),
                      ),
                      const SizedBox(height: 16),
                      customDropDownField(
                        hint: 'الجنس',
                        validator: (val) => Validators.notEmpty(val),
                        items: genderItems,
                        value: child.gender,
                        onChanged: (val) => cubit.updateChild(
                          childIndex,
                          child.copyWith(gender: val),
                        ),
                      ),
                      const SizedBox(height: 16),
                      customDropDownField(
                        hint: 'الحالة الصحية',
                        validator: (val) => Validators.notEmpty(val),
                        items: healthStatusOptions,
                        value: child.healthStatus,
                        onChanged: (val) => cubit.updateChild(
                          childIndex,
                          child.copyWith(healthStatus: val),
                        ),
                      ),
                      // العمر
                      const SizedBox(height: 16),
                      // العمر
                      CustomDatePicker(
                        validator: (value) => Validators.validChildDate(value),
                        label: "العمر",
                        controller: cubit.childrenAgeControllers[childIndex],
                        initialDate: cubit.selectedDate,
                        onDateSelected: (DateTime value) {
                          // خزّن العمر بالـ state
                          cubit.updateChild(
                            childIndex,
                            child.copyWith(age: value),
                          );

                          // cubit.childrenAgeControllers[childIndex].text =
                          // "${value.year}-${value.month}-${value.day}";
                          // خزّن العمر كنص بالـ TextEditingController
                        },
                      ),
                      const SizedBox(height: 16),
                      customDropDownField(
                        validator: (val) => Validators.notEmpty(val),
                        items: eduStateItems,
                        value: child.studyStatus,
                        hint: "حالة الدراسة",
                        onChanged: (val) {
                          if (val != null) {
                            final shouldClearDocument =
                                val != "مستمر في الدراسة" &&
                                val != "راسب في صفه";
                            cubit.updateChild(
                              childIndex,
                              child.copyWith(
                                studyStatus: val,
                                // إذا غير مستمر أو راسب → الصف يصبح null داخليًا
                                schoolGrade:
                                    (val == "مستمر في الدراسة" ||
                                        val == "راسب في صفه")
                                    ? child.schoolGrade
                                    : "لايوجد",
                                studyDocument: shouldClearDocument
                                    ? null
                                    : child.studyDocument,
                              ),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 16),
                      // الصف الدراسي
                      if (isStudying)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            customDropDownField(
                              validator: (value) => Validators.notEmpty(value),
                              items: buildDropdownItems(gradeOptions),
                              value: selectedGrade,
                              hint: "الصف الدراسي",
                              onChanged: (val) {

                                if (val != null) {
                                  cubit.updateChild(
                                    childIndex,
                                    child.copyWith(schoolGrade: val),
                                  );
                                }
                              },
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),

                      // حالة الدراسة
                      const SizedBox(height: 16),

                      // رفع الملف الدراسي
                      if (isStudying)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            DocumentUploadCardCustom(
                              onPressed: () async {
                                final result = await FilePicker.platform
                                    .pickFiles(
                                      type: FileType.custom,
                                      allowedExtensions: ['pdf', 'jpg', 'png'],
                                    );
                                if (result != null) {
                                  cubit.updateChild(
                                    childIndex,
                                    child.copyWith(
                                      studyDocument: result.files.single.path,
                                    ),
                                  );
                                }
                              },

                              title: child.studyDocument == null
                                  ? "رفع الملف الدراسي"
                                  : "تم رفع الملف",
                              icon: Icons.menu_book,
                            ),
                            if (child.studyDocument != null)
                              Text(
                                "تم رفع الملف: ${child.studyDocument!.split('/').last}",
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontSize: 12,
                                ),
                              ),
                          ],
                        ),

                      // // ملاحظات الطفل
                      // CustomTextField(
                      //   label: "ملاحظات",
                      //   controller: cubit.childrenNotesControllers[childIndex],
                      //   onChanged: (val) => cubit.updateChild(
                      //     childIndex,
                      //     child.copyWith(notes: val),
                      //   ),
                      // ),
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
