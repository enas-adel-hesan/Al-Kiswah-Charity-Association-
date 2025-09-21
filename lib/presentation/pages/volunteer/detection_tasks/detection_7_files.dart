import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:kccd_user/core/constants/colors.dart';

import '../../../bloc/volunteer/detection/cubit.dart';
import '../../../bloc/volunteer/detection/state.dart';

class FamilyFilesUploadPage extends StatelessWidget {
  const FamilyFilesUploadPage({super.key});

  Future<void> _pickFile(
      BuildContext context,
      String type,
      Function(String) onFilePicked,
      ) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result != null && result.files.single.path != null) {
      onFilePicked(result.files.single.path!); // المسار الكامل
    }
  }


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetectionCubit, FamilyFormState>(
      builder: (context, state) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                "رفع ملفات العائلة",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 16),

              // ================== دفتر العائلة ==================
              DocumentUploadCardCustom(
                title: 'دفتر العائلة',
                icon: Icons.book,
                fileName: state.familyFiles.familyBook,
                onPressed: () {
                  _pickFile(context, 'familyBook', (fileName) {
                    context.read<DetectionCubit>().updateFiles(
                      state.familyFiles.copyWith(familyBook: fileName),
                    );
                  });
                },
              ),

              // ================== عقد الإيجار (إذا ملكية = إيجار) ==================
              if (state.familyInfo.propertyType == 'أجرة')
                DocumentUploadCardCustom(
                  title: 'عقد الإيجار',
                  icon: Icons.description,
                  fileName: state.familyFiles.rentalContract,
                  onPressed: () {
                    _pickFile(context, 'rentalContract', (fileName) {
                      context.read<DetectionCubit>().updateFiles(
                        state.familyFiles.copyWith(rentalContract: fileName),
                      );
                    });
                  },
                ),

              // ================== شهادة وفاة الأب (إذا الأب متوفى) ==================
              if (state.father.healthStatus == 'متوفي')
                DocumentUploadCardCustom(
                  title: 'شهادة وفاة الأب',
                  icon: Icons.article,
                  fileName: state.familyFiles.deathCertificate,
                  onPressed: () {
                    _pickFile(context, 'fatherDeathCertificate', (fileName) {
                      context.read<DetectionCubit>().updateFiles(
                        state.familyFiles.copyWith(deathCertificate: fileName),
                      );
                    });
                  },
                ),
              DocumentUploadCardCustom(
                title: 'ملفات أخرى',
                icon: Icons.article,
                fileName: state.familyFiles.otherFiles,
                onPressed: () {
                  _pickFile(context, 'otherFiles', (fileName) {
                    context.read<DetectionCubit>().updateFiles(
                      state.familyFiles.copyWith(otherFiles: fileName),
                    );
                  });
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

// ================== ويدجت الرفع ==================
class DocumentUploadCardCustom extends StatelessWidget {
  final String title;
  final IconData icon;
  final String? fileName;
  final VoidCallback onPressed;

  const DocumentUploadCardCustom({
    super.key,
    required this.title,
    required this.icon,
    required this.onPressed,
    this.fileName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.blue.shade50,
            child: Icon(icon, size: 30, color: AppColors.primaryColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  fileName ?? "لم يتم رفع ملف بعد",
                  style: TextStyle(
                    fontSize: 14,
                    color: fileName == null
                        ? Colors.grey
                        : Colors.green.shade700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: onPressed,
            icon: const Icon(Icons.upload_file),
            label: const Text("رفع"),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.secondaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
