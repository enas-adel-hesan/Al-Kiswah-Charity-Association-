import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kccd_user/data/models/family_info_model.dart';
import 'package:kccd_user/data/models/task_by_id.dart';
import 'package:kccd_user/presentation/pages/volunteer/detection_tasks/detection_8_notes.dart';
import '../../../../app_links.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/utils/handleNetworkCall.dart';
import '../../../../data/services/preference_service.dart';
import '../../../pages/volunteer/detection_tasks/detection_1_mother.dart';
import '../../../pages/volunteer/detection_tasks/detection_2_father.dart';
import '../../../pages/volunteer/detection_tasks/detection_3_trustee.dart';
import '../../../pages/volunteer/detection_tasks/detection_4_sponsor.dart';
import '../../../pages/volunteer/detection_tasks/detection_5_family_info.dart';
import '../../../pages/volunteer/detection_tasks/detection_6_children.dart';
import 'state.dart';

class DetectionCubit extends Cubit<FamilyFormState> {
  final PreferencesService preferences;
  final NetworkInfo networkInfo = GetIt.I<NetworkInfo>();

  DetectionCubit(this.preferences) : super(const FamilyFormState()) {
    _initControllers();
  }

  DateTime selectedDate = DateTime.now();

  // ================== Form Keys ==================
  final formKeyMother = GlobalKey<FormState>();
  final formKeyFather = GlobalKey<FormState>();
  final formKeyGuardian = GlobalKey<FormState>();
  final formKeySponsor = GlobalKey<FormState>();
  final formKeyFamilyInfo = GlobalKey<FormState>();
  final formKeyNotesFamilyInfo = GlobalKey<FormState>();
  List<GlobalKey<FormState>> childrenFormKeys = [];
  int? userId;
  int? motherId;
  int? fatherId;
  int? guardianId;
  int? sponsorId;

  //......................
  int? mId;
  int? fId;
  int? gId;
  int? sId;

  // ================== TextEditingControllers ==================
  late TextEditingController motherNameController;
  late TextEditingController motherNationalIdController;

  late TextEditingController fatherNameController;
  late TextEditingController fatherNationalIdController;
  late TextEditingController fatherDeathReasonController;

  late TextEditingController guardianNameController;
  late TextEditingController guardianNationalIdController;
  late TextEditingController guardianRelationController;

  late TextEditingController sponsorNameController;
  late TextEditingController sponsorNationalIdController;
  late TextEditingController sponsorPhoneController;
  late TextEditingController sponsorRelationController;

  late TextEditingController familyAddressController;
  late TextEditingController familyPropertyTypeController;
  late TextEditingController familyPropertyStatusController;
  late TextEditingController familySectorController;
  late TextEditingController familyBookNumberController;
  late TextEditingController landNumberController;
  late TextEditingController familyNotesController;
  late TextEditingController familyChildrenNumController;

  // ================== Children Controllers ==================
  List<TextEditingController> childrenNameControllers = [];
  List<TextEditingController> childrenAgeControllers = [];
  List<TextEditingController> childrenGradeControllers = [];
  List<TextEditingController> childrenNotesControllers = [];
  List<TextEditingController> childrenStudyFileControllers = [];
  List<TextEditingController> childrenIdsControllers = [];

  // ================== Initialize Controllers ==================
  void _initControllers() {
    motherNameController = TextEditingController();
    motherNationalIdController = TextEditingController();

    fatherNameController = TextEditingController();
    fatherNationalIdController = TextEditingController();
    fatherDeathReasonController = TextEditingController();

    guardianNameController = TextEditingController();
    guardianNationalIdController = TextEditingController();
    guardianRelationController = TextEditingController();

    sponsorNameController = TextEditingController();
    sponsorNationalIdController = TextEditingController();
    sponsorPhoneController = TextEditingController();
    sponsorRelationController = TextEditingController();

    familyAddressController = TextEditingController();
    familyPropertyTypeController = TextEditingController();
    familyPropertyStatusController = TextEditingController();
    familySectorController = TextEditingController();
    familyBookNumberController = TextEditingController();
    landNumberController = TextEditingController();
    familyNotesController = TextEditingController();
    familyChildrenNumController = TextEditingController();
  }

  void _adjustChildControllers(int num) {
    while (childrenNameControllers.length < num) {
      childrenNameControllers.add(TextEditingController());
      childrenAgeControllers.add(TextEditingController());
      childrenGradeControllers.add(TextEditingController());
      childrenNotesControllers.add(TextEditingController());
      childrenStudyFileControllers.add(TextEditingController());
      childrenIdsControllers.add(TextEditingController());
    }
    if (childrenNameControllers.length > num) {
      childrenNameControllers.removeRange(num, childrenNameControllers.length);
      childrenAgeControllers.removeRange(num, childrenAgeControllers.length);
      childrenGradeControllers.removeRange(
        num,
        childrenGradeControllers.length,
      );
      childrenNotesControllers.removeRange(
        num,
        childrenNotesControllers.length,
      );
      childrenStudyFileControllers.removeRange(
        num,
        childrenStudyFileControllers.length,
      );
      childrenIdsControllers.removeRange(
        num,
        childrenIdsControllers.length,
      );
    }
  }

  void _adjustChildFormKeys(int num) {
    while (childrenFormKeys.length < num) {
      childrenFormKeys.add(GlobalKey<FormState>());
    }
    if (childrenFormKeys.length > num) {
      childrenFormKeys.removeRange(num, childrenFormKeys.length);
    }
  }

  void initializeChildrenControllers(int count) {
    _adjustChildControllers(count);
    _adjustChildFormKeys(count);

    // توليد قائمة الأطفال حسب العدد المطلوب، حتى لو المصفوفة فارغة
    final updatedChildren = List<ChildData>.generate(
      count,
          (index) =>
      index < state.children.length
          ? state.children[index] // حافظ على بيانات موجودة
          : const ChildData(), // أو جديد إذا مش موجود
    );

    emit(state.copyWith(children: updatedChildren, numberOfChildren: count));
  }

  // ================== Update Data ==================
  void updateMother(MotherData mother) {
    emit(state.copyWith(mother: mother));
  }

  void updateFather(FatherData father) {
    emit(state.copyWith(father: father));
  }

  void updateGuardian(GuardianData guardian) {
    emit(state.copyWith(guardian: guardian));
  }

  void updateSponsor(SponsorData sponsor) {
    emit(state.copyWith(sponsor: sponsor));
  }

  void updateFamilyInfo(FamilyInfo familyInfo) {
    emit(state.copyWith(familyInfo: familyInfo));
  }

  void updateNumberOfChildren(int num) {
    _adjustChildControllers(num);
    _adjustChildFormKeys(num);
    final updatedChildren = List<ChildData>.generate(
      num,
          (index) =>
      index < state.children.length
          ? state.children[index]
          : const ChildData(),
    );
    emit(state.copyWith(numberOfChildren: num, children: updatedChildren));
  }

  void updateChild(int index, ChildData child) {
    if (index < 0 || index >= state.children.length) return;
    final updatedChildren = List<ChildData>.from(state.children);
    updatedChildren[index] = child;
    emit(state.copyWith(children: updatedChildren));
  }

  void updateFiles(FamilyFiles files) {
    emit(state.copyWith(familyFiles: files));
  }

  // ================== Validation ==================
  bool validatePage(Widget page) {
    if (page is Detection1Mother) {
      return formKeyMother.currentState?.validate() ?? false;
    } else if (page is Detection2Father) {
      return formKeyFather.currentState?.validate() ?? false;
    } else if (page is DetectionGuardian) {
      return formKeyGuardian.currentState?.validate() ?? false;
    } else if (page is DetectionSponsor) {
      return formKeySponsor.currentState?.validate() ?? false;
    } else if (page is FamilyInfoPage) {
      return formKeyFamilyInfo.currentState?.validate() ?? false;
    } else if (page is FamilyNotesPage) {
      return formKeyNotesFamilyInfo.currentState?.validate() ?? false;
    } else if (page is ChildrenInfoPage) {
      final key = childrenFormKeys[page.childIndex];
      //    final child = state.children[page.childIndex];

      // تحقق الفورم مباشرةً
      final isValid = key.currentState?.validate() ?? false;

      // // تحقق من رفع ملف الدراسة إذا موجود
      // final hasFile = !child.canUploadStudyDocument ||
      //     (child.studyDocument != null && child.studyDocument!.isNotEmpty);
      //
      return isValid;
    }
    return true;
  }

  bool validateFiles() {
    final files = state.familyFiles;
    if (files.familyBook == null || files.familyBook!.isEmpty) return false;
    if (state.familyInfo.propertyType == "أجرة" &&
        (files.rentalContract == null || files.rentalContract!.isEmpty)) {
      return false;
    }
    if (state.father.healthStatus == 'متوفي' &&
        (files.deathCertificate == null || files.deathCertificate!.isEmpty)) {
      return false;
    }
    return true;
  }

  bool validateChildren() {
    for (int i = 0; i < state.children.length; i++) {
      final child = state.children[i];
      final key = childrenFormKeys[i];

      if (!(key.currentState?.validate() ?? false)) {
        return false;
      }

      if (child.canUploadStudyDocument) {
        if (child.studyDocument == null || child.studyDocument!.isEmpty) {
          return false;
        }
      }
    }
    return true;
  }

  bool validateChildFile(int index) {
    final child = state.children[index];

    // تحقق من رفع ملف الدراسة إذا موجود
    final hasFile =
        !child.canUploadStudyDocument ||
            (child.studyDocument != null && child.studyDocument!.isNotEmpty);

    return hasFile;
  }

  // ================== Dispose Controllers ==================
  @override
  Future<void> close() {
    motherNameController.dispose();
    motherNationalIdController.dispose();
    fatherNameController.dispose();
    fatherNationalIdController.dispose();
    fatherDeathReasonController.dispose();
    guardianNameController.dispose();
    guardianNationalIdController.dispose();
    guardianRelationController.dispose();
    sponsorNameController.dispose();
    sponsorNationalIdController.dispose();
    sponsorPhoneController.dispose();
    sponsorRelationController.dispose();
    familyAddressController.dispose();
    familySectorController.dispose();
    familyPropertyTypeController.dispose();
    familyPropertyStatusController.dispose();
    familyBookNumberController.dispose();
    landNumberController.dispose();
    familyNotesController.dispose();
    for (var c in childrenNameControllers) {
      c.dispose();
    }
    for (var c in childrenAgeControllers) {
      c.dispose();
    }
    for (var c in childrenGradeControllers) {
      c.dispose();
    }
    for (var c in childrenNotesControllers) {
      c.dispose();
    }
    for (var c in childrenStudyFileControllers) {
      c.dispose();
    }
    return super.close();
  }

  Future<FamilyInfoModel> apiCall(int id) async {
    final response = await DioHelper.getData(
      url: "${AppLinks.getFamilyDetectionById}/$id",
      token: preferences.token,
    );
    return FamilyInfoModel.fromJson(response.data);
  }

  Future<void> getAllTasks(int id) async {
    emit(state.copyWith(status: FormStatus.loading));

    final result = await handleNetworkCall<FamilyInfoModel>(
      networkInfo,
          () => apiCall(id),
    );

    result.fold(
          (failure) {
        print("...........................");
        print(failure.message);
        print("...........................");
        if (failure.message == 'لم يتم العثور على كشف العائلة المطلوب') {
          emit(
            state.copyWith(
              //  children: state.children, // المصطفة بعد initialize + fill
              status: FormStatus.success,
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: FormStatus.error,
              errorMessage: failure.toString(), // أو failure.message إذا متوفر
            ),
          );
        }
      },
          (model) {
        userId = model.data?.detectionInfo?.userId ?? 0;
        for (int i = 0; i < model.data!.familyMembers!.length; i++) {
          String? type = model.data!.familyMembers?[i].relationshipType;
          int? id = model.data!.familyMembers?[i].familyMemberId;
          int? nid = model.data!.familyMembers?[i].id;
          if (type == "الأب") {
            fatherId = id as int;
            fId = nid!;
          } else if (type == "الأم") {
            motherId = id as int;
            mId = nid!;
          } else {
            if (model.data!.familyMembers![i].sponsor != null) {
              sponsorId = id as int;
              sId = nid!;
            }
            if (model.data!.familyMembers![i].trustee != null) {
              guardianId = id as int;
              gId = nid!;
            }
          }
        }
        // 1️⃣ حوّل النموذج إلى state
        final newState = _mapModelToState(model);

        // 2️⃣ حدّد عدد الأطفال وحدث مصفوفة الأطفال
        final numberOfChildren = model.data?.familyInfo?.numberOfChildren ?? 0;
        initializeChildrenControllers(numberOfChildren);
        // ⚠️ تأكد أن initializeChildrenControllers يحافظ على بيانات الأطفال القديمة عند التعديل

        // 3️⃣ عبّي الـ Controllers بالقيم القادمة من السيرفر
        _fillControllers(model);

        // 4️⃣ أرسل الحالة الجديدة
        emit(
          newState.copyWith(
            children: state.children, // المصطفة بعد initialize + fill
            status: FormStatus.success,
          ),
        );
      },
    );
  }

  //  FamilyInfoModel dataModel;

  void _fillControllers(FamilyInfoModel model) {
    final data = model.data;
    if (data == null) return;

    // 👩 الأم
    final mother = data.familyMembers?.firstWhere(
          (m) => m.relationshipType == "الأم",
      orElse: () => FamilyMembers(),
    );
    motherNameController.text = mother?.threePartName ?? "";
    motherNationalIdController.text = mother?.nationalNumber ?? "";

    // 👨 الأب
    final father = data.familyMembers?.firstWhere(
          (m) => m.relationshipType == "الأب",
      orElse: () => FamilyMembers(),
    );
    fatherNameController.text = father?.threePartName ?? "";
    fatherNationalIdController.text = father?.nationalNumber ?? "";
    fatherDeathReasonController.text = father?.causeOfDeath ?? "";

    // 👨‍👩‍👧‍👦 الوصي
    final trustee = data.familyMembers?.firstWhere(
          (m) => m.trustee == 1,
      orElse: () => FamilyMembers(),
    );
    guardianNameController.text = trustee?.threePartName ?? "";
    guardianNationalIdController.text = trustee?.nationalNumber ?? "";
    guardianRelationController.text = trustee?.relationshipType ?? "";

    // 🤝 الكفيل
    final sponsor = data.familyMembers?.firstWhere(
          (m) => m.sponsor == 1,
      orElse: () => FamilyMembers(),
    );
    sponsorNameController.text = sponsor?.threePartName ?? "";
    sponsorNationalIdController.text = sponsor?.nationalNumber ?? "";
    sponsorRelationController.text = sponsor?.relationshipType ?? "";

    // 🏠 معلومات العائلة
    final family = data.familyInfo;
    familyAddressController.text = family?.address ?? "";
    familyPropertyTypeController.text = family?.housingType ?? "";
    familyPropertyStatusController.text = family?.housingCondition ?? "";
    familyBookNumberController.text =
        family?.familyBookNumber?.toString() ?? "";
    landNumberController.text = family?.landLineNumber ?? "";
    familyChildrenNumController.text =
        family?.numberOfChildren?.toString() ?? "";

    // 👶 الأطفال
    // 👶 الأطفال
    final numberOfChildren = data.familyInfo?.numberOfChildren ?? 0;
    // 1. تهيئة الـ controllers والـ form keys
    initializeChildrenControllers(numberOfChildren);
    final childrenFromServer = data.children ?? [];

    // 2. ملئ بيانات الأطفال مع الاحتفاظ بالبيانات القديمة
    final updatedChildren = List<ChildData>.generate(numberOfChildren, (index) {
      if (index < childrenFromServer.length) {
        final c = childrenFromServer[index];
        childrenNameControllers[index].text = c.threePartName ?? '';
        final birthDate = DateTime.tryParse(c.birthDate ?? "");
        childrenAgeControllers[index].text = birthDate != null
            ? "${birthDate.year}-${birthDate.month}-${birthDate.day}"
            : "";
        if (c.childId != null) {
          childrenIdsControllers[index].text = c.childId.toString();
        }

        return ChildData(
          fullName: c.threePartName ?? "",
          age: DateTime.tryParse(c.birthDate ?? ""),
          gender: c.gender ?? '',
          healthStatus: c.healthStatus ?? '',
          schoolGrade: c.grade ?? "",
          notes: c.rejectionReasons?.join(", "),
          studyStatus: c.educationStatus ?? "",
        );
      } else {
        return state.children.length > index
            ? state.children[index] // حافظ على بيانات المستخدم لو سبق وكتب
            : const ChildData(); // أو جديد إذا فارغ
      }
    });
    emit(
      state.copyWith(
        children: updatedChildren,
        numberOfChildren: numberOfChildren,
      ),
    );
  }

  FamilyFormState _mapModelToState(FamilyInfoModel model) {
    final data = model.data;

    // 👩 الأم
    final mother = data?.familyMembers?.firstWhere(
          (m) => m.relationshipType == "الأم",
      orElse: () => FamilyMembers(),
    );

    // 👨 الأب
    final father = data?.familyMembers?.firstWhere(
          (m) => m.relationshipType == "الأب",
      orElse: () => FamilyMembers(),
    );

    // 👨‍👩‍👧‍👦 الوصي
    final guardian = data?.familyMembers?.firstWhere(
          (m) => m.trustee == 1,
      orElse: () => FamilyMembers(),
    );

    // 🤝 الكفيل
    final sponsor = data?.familyMembers?.firstWhere(
          (m) => m.sponsor == 1,
      orElse: () => FamilyMembers(),
    );

    // 🏠 معلومات العائلة
    final family = data?.familyInfo;
    final detectionInfo = data?.detectionInfo;

    // 👶 الأطفال
    final children = data?.children ?? [];

    return state.copyWith(
      mother: MotherData(
        fullName: mother?.threePartName ?? "",
        nationalId: mother?.nationalNumber ?? "",
        healthStatus: mother?.healthStatus ?? "",
        socialStatus: mother?.maritalStatus ?? "",
        isGuardian: (mother?.trustee ?? 0) == 1,
        isSponsor: (mother?.sponsor ?? 0) == 1,
        deathReason: mother?.causeOfDeath,
      ),
      father: FatherData(
        fullName: father?.threePartName ?? "",
        nationalId: father?.nationalNumber ?? "",
        healthStatus: father?.healthStatus ?? "",
        socialStatus: father?.maritalStatus ?? "",
        isGuardian: (father?.trustee ?? 0) == 1,
        isSponsor: (father?.sponsor ?? 0) == 1,
        deathReason: father?.causeOfDeath,
      ),
      guardian: GuardianData(
        fullName: guardian?.threePartName ?? "",
        nationalId: guardian?.nationalNumber ?? "",
        relationToFamily: guardian?.relationshipType ?? "",
      ),
      sponsor: SponsorData(
        fullName: sponsor?.threePartName ?? "",
        nationalId: sponsor?.nationalNumber ?? "",
        relationToFamily: sponsor?.relationshipType ?? "",
      ),
      familyInfo: FamilyInfo(
        address: family?.address ?? "",
        propertyType: family?.housingType ?? "",
        residenceCondition: family?.housingCondition ?? "",
        landNum: family?.landLineNumber ?? "",
        bookNum: family?.familyBookNumber?.toString() ?? "",
        sector: detectionInfo?.sectorId,
      ),
      children: children
          .map(
            (c) =>
            ChildData(
              fullName: c.threePartName ?? "",
              gender: c.gender ?? "",
              healthStatus: c.healthStatus ?? "",
              age: DateTime.tryParse(c.birthDate ?? ""),
              schoolGrade: c.grade ?? "",
              studyStatus: c.educationStatus ?? "",
              notes: c.rejectionReasons?.join(", "),
            ),
      )
          .toList(),
      numberOfChildren: family?.numberOfChildren ?? 0,
    );
  }

  ///////////////////////////////////////////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////////////////////////////////////////

  Future<void> submitDetection(int id) async {
    await getTask(id);
    print("...........started............................");

    final headers = {
      "Accept": "application/json",
      "Authorization": "Bearer ${preferences.token}",
    };

    final formMap = <String, dynamic>{
      // 🏠 Family Info
      "SectorID": state.familyInfo.sector?.toString(),
      "Address": state.familyInfo.address,
      "HousingType": state.familyInfo.propertyType,
      "HousingCondition": state.familyInfo.residenceCondition,
      "LandLineNumber": state.familyInfo.landNum,
      "NumberOfChildren": state.numberOfChildren?.toString(),
      "FamilyBookNumber": state.familyInfo.bookNum,
      "DetectionNotes": familyNotesController.text,
      "UserID": preferences.userId?.toString(),

      // 👩 الأم
      'family_members[1][RelationshipType]': "الأم",
      'family_members[1][ThreePartName]': state.mother.fullName,
      'family_members[1][NationalNumber]': state.mother.nationalId,
      'family_members[1][HealthStatus]': state.mother.healthStatus,
      'family_members[1][MaritalStatus]': state.mother.socialStatus,
      'family_members[1][Trustee]': state.mother.isGuardian == true ? "1" : "0",
      'family_members[1][Sponsor]': state.mother.isSponsor == true ? "1" : "0",
      'family_members[1][CauseOfDeath]': state.mother.deathReason,
      'family_members[1][FamilyMemberID]': motherId,
      'family_members[1][id]': mId,

      // 👨 الأب
      'family_members[0][ThreePartName]': state.father.fullName,
      'family_members[0][RelationshipType]': 'الأب',
      'family_members[0][NationalNumber]': state.father.nationalId,
      'family_members[0][HealthStatus]': state.father.healthStatus,
      "father[MaritalStatus]": state.father.socialStatus,
      'family_members[0][Trustee]': state.father.isGuardian == true ? "1" : "0",
      'family_members[0][Sponsor]': state.father.isSponsor == true ? "1" : "0",
      'family_members[0][CauseOfDeath]': state.father.deathReason,
      'family_members[0][FamilyMemberID]': fatherId,
      'family_members[0][id]': fId,
    };

// 👨‍👩‍👧‍👦 الوصي (اختياري)
    if (state.guardian != null) {
      formMap.addAll({
        'family_members[2][RelationshipType]': state.guardian?.relationToFamily,
        'family_members[2][ThreePartName]': state.guardian?.fullName,
        'family_members[2][Trustee]': "1",
        'family_members[2][Sponsor]': state.guardian?.isSponsor == true
            ? "1"
            : "0",
        'family_members[2][NationalNumber]': state.guardian?.nationalId,
        'family_members[2][HealthStatus]': state.guardian?.healthStatus,
        'family_members[2][FamilyMemberID]': guardianId,
        'family_members[2][id]': gId,
      });
    }

// 🤝 الكفيل (اختياري)
    if (state.sponsor != null) {
      formMap.addAll({
        'family_members[3][RelationshipType]': state.sponsor?.relationToFamily,
        'family_members[3][Sponsor]': "1",
        'family_members[3][Trustee]': "0",
        'family_members[3][NationalNumber]': state.sponsor?.nationalId,
        'family_members[3][HealthStatus]': state.sponsor?.healthStatus,
        'family_members[3][FamilyMemberID]': sponsorId,
        'family_members[3][id]': sId,
      });
    }

    // 👶 الأطفال
    for (int i = 0; i < state.children.length; i++) {
      final child = state.children[i];
      formMap["children[$i][ThreePartName]"] = child.fullName;
      formMap["children[$i][BirthDate]"] = child.age != null
          ? child.age!
          .toIso8601String()
          .split("T")
          .first
          : "";
      formMap["children[$i][Grade]"] = child.schoolGrade;
      formMap["children[$i][Gender]"] = child.gender;
      formMap["children[$i][HealthStatus]"] = child.healthStatus;
      formMap["children[$i][EducationStatus]"] = child.studyStatus;
      formMap["children[$i][Notes]"] = child.notes ?? "";
      formMap["children[$i][ChildID]"] = childrenIdsControllers[i].text;

      // 📎 ملف دراسة الطفل
      if (child.canUploadStudyDocument &&
          child.studyDocument != null &&
          child.studyDocument!.isNotEmpty) {
        formMap["children[$i][StudyFile]"] = await MultipartFile.fromFile(
          child.studyDocument!,
        );
      }
    }

    // 📂 ملفات العائلة
    final files = <MultipartFile>[];
    if (state.familyFiles.familyBook != null &&
        state.familyFiles.familyBook!.isNotEmpty) {
      files.add(
        await MultipartFile.fromFile(
          state.familyFiles.familyBook!,
          filename: "family_book.jpg",
        ),
      );
    }
    if (state.familyFiles.rentalContract != null &&
        state.familyFiles.rentalContract!.isNotEmpty) {
      files.add(
        await MultipartFile.fromFile(
          state.familyFiles.rentalContract!,
          filename: "rental_contract.jpg",
        ),
      );
    }
    if (state.familyFiles.deathCertificate != null &&
        state.familyFiles.deathCertificate!.isNotEmpty) {
      files.add(
        await MultipartFile.fromFile(
          state.familyFiles.deathCertificate!,
          filename: "death_certificate.jpg",
        ),
      );
    }
    if (state.familyFiles.idCard != null &&
        state.familyFiles.idCard!.isNotEmpty) {
      files.add(
        await MultipartFile.fromFile(
          state.familyFiles.idCard!,
          filename: "id_card.pdf",
        ),
      );
    }
    if (state.familyFiles.otherFiles != null &&
        state.familyFiles.otherFiles!.isNotEmpty) {
      files.add(
        await MultipartFile.fromFile(
          state.familyFiles.otherFiles!,
          filename: "other_file.pdf",
        ),
      );
    }
    formMap["documents[family_book]"] = await MultipartFile.fromFile(
      state.familyFiles.familyBook!,
      filename: "family_book.pdf",
    );

    if (state.familyFiles.rentalContract != null &&
        state.familyFiles.rentalContract!.isNotEmpty) {
      formMap["documents[rental_contract]"] = await MultipartFile.fromFile(
        state.familyFiles.rentalContract!,
        filename: "rental_contract.pdf",
      );
    }

    if (state.father.healthStatus == 'متوفي' &&
        state.familyFiles.deathCertificate != null &&
        state.familyFiles.deathCertificate!.isNotEmpty) {
      formMap["documents[death_certificate_father]"] =
      await MultipartFile.fromFile(
        state.familyFiles.deathCertificate!,
        filename: "death_certificate.pdf",
      );
    }

    if (state.familyFiles.idCard != null &&
        state.familyFiles.idCard!.isNotEmpty) {
      formMap["documents[id_card]"] = await MultipartFile.fromFile(
        state.familyFiles.idCard!,
        filename: "id_card.jpg",
      );
    }

    if (state.familyFiles.otherFiles != null &&
        state.familyFiles.otherFiles!.isNotEmpty) {
      formMap["documents[other_files]"] = await MultipartFile.fromFile(
        state.familyFiles.otherFiles!,
        filename: "other_file.jpg",
      );
    }

    formMap.forEach((key, value) {
      if (value is MultipartFile) {
        print("$key: File(${value.filename})");
      } else {
        print("$key: $value");
      }
    });
    print(familyId);
    // 🚀 Dio request
    final data = FormData.fromMap(formMap);
    final dio = Dio();
    try {
      final response = await dio.post(
        "${AppLinks.confirmDetection}/$familyId",
        options: Options(headers: headers),
        data: data,
      );

      print("✅ Success: ${response.data}");
    } on DioException catch (e) {
      if (e.response != null) {
        print(
            "❌ Server returned ${e.response!.statusCode}: ${e.response!.data}");
      } else {
        print("❌ Dio Error: ${e.message}");
      }
    }


    //   if (response.statusCode == 200) {
    //   if (response.statusCode == 200) {
    //     print("✅ Success: ${response.data}");
    //   } else {
    //     print("❌ Error: ${response.statusMessage}");
    //   }
    // } catch (e, s) {
    //   print("❌ Exception: $e");
    //   print(response.data);
    //   print(s);
  }

  late TaskByIdModel task;
  late int? familyId;
  Future<void> getTask(int id) async {
    print("...........started............................");

    final headers = {
      "Accept": "application/json",
      "Authorization": "Bearer ${preferences.token}",
    };
    final dio = Dio();
    try {
      final response = await dio.get(
        "${AppLinks.getTaskById}/$id",
        options: Options(headers: headers),

      );
task=TaskByIdModel.fromJson(response.data);
print(task);
familyId=task.data?.familySponsorshipRequestId;
      print("✅ Success: ${response.data}");
    } on DioException catch (e) {
      if (e.response != null) {
        print(
            "❌ Server returned ${e.response!.statusCode}: ${e.response!.data}");
      } else {
        print("❌ Dio Error: ${e.message}");
      }
    }
  }


//
//
//
//

//
//
//
//
//
//
//
//
//
//
}