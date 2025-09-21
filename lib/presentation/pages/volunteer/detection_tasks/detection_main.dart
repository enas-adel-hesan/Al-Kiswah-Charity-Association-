import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_user/presentation/bloc/volunteer/detection/cubit.dart';
import 'package:kccd_user/presentation/pages/volunteer/detection_tasks/detection_8_notes.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings/apply_for_guarantee_strings_manger.dart';
import '../../../../injection_container.dart';
import '../../../bloc/volunteer/detection/state.dart';
import '../../../widgets/auth_widgets/button_widget.dart';
import 'detection_1_mother.dart';
import 'detection_2_father.dart';
import 'detection_3_trustee.dart';
import 'detection_4_sponsor.dart';
import 'detection_5_family_info.dart';
import 'detection_6_children.dart';
import 'detection_7_files.dart';

class DetectionMain extends StatelessWidget {
  final int id;

  const DetectionMain({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<DetectionCubit>()..getAllTasks(id)),
        BlocProvider(create: (_) => DetectionPageControllerCubit()),
      ],
      child:  _DetectionView(id),
    );
  }
}

class _DetectionView extends StatelessWidget {
  final int id;
  const _DetectionView(this.id);

  List<Widget> _buildPages(FamilyFormState state) {
    List<Widget> pages = [Detection1Mother(), Detection2Father()];

    if (state.showGuardianPage) {
      pages.add(DetectionGuardian());
    }

    if (state.showSponsorPage) {
      pages.add(DetectionSponsor());
    }

    pages.add(FamilyInfoPage());
    print("KKKKKKKKKKKKKKKKKKKKKKKKKKKKKK");
    print(state.children.length);
    print("KKKKKKKKKKKKKKKKKKKKKKKKKKKKKK");
    // صفحات الأطفال الديناميكية
    for (int i = 0; i < state.children.length; i++) {
      pages.add(ChildrenInfoPage(childIndex: i));
    }

    pages.add(FamilyFilesUploadPage());
    pages.add(FamilyNotesPage());

    return pages;
  }

  @override
  Widget build(BuildContext context) {
    final pageCubit = context.read<DetectionPageControllerCubit>();
    final formCubit = context.read<DetectionCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('طلب الكشف'),
        leading: BlocBuilder<DetectionPageControllerCubit, int>(
          builder: (context, currentPage) {
            return currentPage > 0
                ? IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => pageCubit.previousPage(),
                  )
                : const SizedBox();
          },
        ),
      ),
      body: BlocBuilder<DetectionCubit, FamilyFormState>(
        builder: (context, formState) {
          final pages = _buildPages(formState);
          if (formState.status == FormStatus.loading) {
            // عرض الـ loader
            return const Center(child: CircularProgressIndicator());
          } else if (formState.status == FormStatus.success) {
            return BlocBuilder<DetectionPageControllerCubit, int>(
              builder: (context, currentPage) {
                final pages = _buildPages(formState);
                return PageView(
                  controller: pageCubit.pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: pages,
                );
              },
            );
          }
          return SizedBox();
        },
      ),

      bottomNavigationBar: BlocBuilder<DetectionPageControllerCubit, int>(
        builder: (context, currentPage) {
          final pages = _buildPages(formCubit.state);
          final currentPageWidget = pages[currentPage];

          final isFilesPage = currentPage == pages.length - 2;
          final isLastPage = currentPage == pages.length - 1;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                if (currentPage > 0)
                  Expanded(
                    child: AuthButton(
                      color: AppColors.whileColor,
                      textColor: AppColors.grey1,
                      onPressed: () => pageCubit.previousPage(),
                      buttonTitle: ApplyForGuaranteeStrings.previous,
                    ),
                  ),
                if (currentPage > 0) const SizedBox(width: 16),
                Expanded(
                  child: AuthButton(
                    onPressed: () async {
                      bool isValid = formCubit.validatePage(currentPageWidget);
                      if (!isValid) return;

                      if (currentPageWidget is ChildrenInfoPage) {
                        if (!formCubit.validateChildFile(currentPageWidget.childIndex)) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('الرجاء رفع الملف للطفل رقم ${currentPageWidget.childIndex + 1}')),
                          );
                          return;
                        }
                      }

                      if (isFilesPage) {
                        if (!formCubit.validateFiles()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('الرجاء رفع جميع الملفات المطلوبة')),
                          );
                          return;
                        }
                      }

                      if (isLastPage) {
                        if (!formCubit.validatePage(currentPageWidget)) return;
                        await formCubit.submitDetection(id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('تم إرسال الطلب بنجاح')),
                        );
                        return; // لا داعي للـ nextPage بعد الصفحة الأخيرة
                      }

                      pageCubit.nextPage(); // استدعاء مرة واحدة فقط
                    },
                    buttonTitle: isLastPage ? 'إرسال الطلب' : 'التالي',
                  ),
                )

              ],
            ),
          );
        },
      ),
    );
  }
}

class DetectionPageControllerCubit extends Cubit<int> {
  DetectionPageControllerCubit() : super(0);
  final PageController pageController = PageController();

  void goToPage(int page) {
    if (page != state) {
      pageController
          .animateToPage(
            page,
            duration: const Duration(milliseconds: 500),
            curve: Curves.fastOutSlowIn,
          )
          .then((_) => emit(page));
    }
  }

  void nextPage() {
    goToPage(state + 1);
  }

  void previousPage() {
    if (state > 0) goToPage(state - 1);
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}
