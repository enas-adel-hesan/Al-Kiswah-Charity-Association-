import 'package:equatable/equatable.dart';

/// ================== Mother Data ==================
class MotherData extends Equatable {
  final String? fullName;
  final String? nationalId;
  final String? healthStatus;
  final String? socialStatus;
  final bool? isGuardian;
  final bool? isSponsor;
  final String? deathReason;

  const MotherData({
    this.fullName,
    this.nationalId,
    this.healthStatus,
    this.socialStatus,
    this.isGuardian,
    this.isSponsor,
    this.deathReason,
  });

  static const _undefined = Object();

  MotherData copyWith({
    Object? fullName = _undefined,
    Object? nationalId = _undefined,
    Object? healthStatus = _undefined,
    Object? socialStatus = _undefined,
    Object? isGuardian = _undefined,
    Object? isSponsor = _undefined,
    Object? deathReason = _undefined,
  }) {
    return MotherData(
      fullName: identical(fullName, _undefined)
          ? this.fullName
          : fullName as String?,
      nationalId: identical(nationalId, _undefined)
          ? this.nationalId
          : nationalId as String?,
      healthStatus: identical(healthStatus, _undefined)
          ? this.healthStatus
          : healthStatus as String?,
      socialStatus: identical(socialStatus, _undefined)
          ? this.socialStatus
          : socialStatus as String?,
      isGuardian: identical(isGuardian, _undefined)
          ? this.isGuardian
          : isGuardian as bool?,
      isSponsor: identical(isSponsor, _undefined)
          ? this.isSponsor
          : isSponsor as bool?,
      deathReason: identical(deathReason, _undefined)
          ? this.deathReason
          : deathReason as String?,
    );
  }

  @override
  List<Object?> get props => [
    fullName,
    nationalId,
    healthStatus,
    socialStatus,
    isGuardian,
    isSponsor,
    deathReason,
  ];
}

/// ================== Father Data ==================
class FatherData extends Equatable {
  final String? fullName;
  final String? nationalId;
  final String? healthStatus;
  final String? socialStatus;
  final bool? isGuardian;
  final bool? isSponsor;
  final String? deathReason;

  const FatherData({
    this.fullName,
    this.nationalId,
    this.healthStatus,
    this.socialStatus,
    this.isGuardian,
    this.isSponsor,
    this.deathReason,
  });

  static const _undefined = Object();

  FatherData copyWith({
    Object? fullName = _undefined,
    Object? nationalId = _undefined,
    Object? healthStatus = _undefined,
    Object? socialStatus = _undefined,
    Object? isGuardian = _undefined,
    Object? isSponsor = _undefined,
    Object? deathReason = _undefined,
  }) {
    return FatherData(
      fullName: identical(fullName, _undefined)
          ? this.fullName
          : fullName as String?,
      nationalId: identical(nationalId, _undefined)
          ? this.nationalId
          : nationalId as String?,
      healthStatus: identical(healthStatus, _undefined)
          ? this.healthStatus
          : healthStatus as String?,
      socialStatus: identical(socialStatus, _undefined)
          ? this.socialStatus
          : socialStatus as String?,
      isGuardian: identical(isGuardian, _undefined)
          ? this.isGuardian
          : isGuardian as bool?,
      isSponsor: identical(isSponsor, _undefined)
          ? this.isSponsor
          : isSponsor as bool?,
      deathReason: identical(deathReason, _undefined)
          ? this.deathReason
          : deathReason as String?,
    );
  }

  @override
  List<Object?> get props => [
    fullName,
    nationalId,
    healthStatus,
    socialStatus,
    isGuardian,
    isSponsor,
    deathReason,
  ];
}

/// ================== Guardian Data ==================
class GuardianData extends Equatable {
  final String? fullName;
  final String? nationalId;
  final String? healthStatus;
  final String? relationToFamily;
  final bool? isSponsor;

  const GuardianData({
    this.fullName,
    this.nationalId,
    this.healthStatus,
    this.relationToFamily,
    this.isSponsor,
  });

  static const _undefined = Object();

  GuardianData copyWith({
    Object? fullName = _undefined,
    Object? nationalId = _undefined,
    Object? healthStatus = _undefined,
    Object? relationToFamily = _undefined,
    Object? isSponsor = _undefined,
  }) {
    return GuardianData(
      fullName: identical(fullName, _undefined)
          ? this.fullName
          : fullName as String?,
      nationalId: identical(nationalId, _undefined)
          ? this.nationalId
          : nationalId as String?,
      healthStatus: identical(healthStatus, _undefined)
          ? this.healthStatus
          : healthStatus as String?,
      relationToFamily: identical(relationToFamily, _undefined)
          ? this.relationToFamily
          : relationToFamily as String?,
      isSponsor: identical(isSponsor, _undefined)
          ? this.isSponsor
          : isSponsor as bool?,
    );
  }

  @override
  List<Object?> get props => [
    fullName,
    nationalId,
    healthStatus,
    relationToFamily,
    isSponsor,
  ];
}

/// ================== Sponsor Data ==================
class SponsorData extends Equatable {
  final String? fullName;
  final String? nationalId;
  final String? phone;
  final String? relationToFamily;
  final String? socialStatus;
  final String? healthStatus;
  final bool? isSponsor;

  const SponsorData({
    this.fullName,
    this.nationalId,
    this.phone,
    this.relationToFamily,
    this.socialStatus,
    this.healthStatus,
    this.isSponsor,
  });

  static const _undefined = Object();

  SponsorData copyWith({
    Object? fullName = _undefined,
    Object? nationalId = _undefined,
    Object? phone = _undefined,
    Object? relationToFamily = _undefined,
    Object? socialStatus = _undefined,
    Object? healthStatus = _undefined,
    Object? isSponsor = _undefined,
  }) {
    return SponsorData(
      fullName: identical(fullName, _undefined)
          ? this.fullName
          : fullName as String?,
      nationalId: identical(nationalId, _undefined)
          ? this.nationalId
          : nationalId as String?,
      phone: identical(phone, _undefined) ? this.phone : phone as String?,
      relationToFamily: identical(relationToFamily, _undefined)
          ? this.relationToFamily
          : relationToFamily as String?,
      socialStatus: identical(socialStatus, _undefined)
          ? this.socialStatus
          : socialStatus as String?,
      healthStatus: identical(healthStatus, _undefined)
          ? this.healthStatus
          : healthStatus as String?,
      isSponsor: identical(isSponsor, _undefined)
          ? this.isSponsor
          : isSponsor as bool?,
    );
  }

  @override
  List<Object?> get props => [
    fullName,
    nationalId,
    phone,
    relationToFamily,
    socialStatus,
    healthStatus,
    isSponsor,
  ];
}

/// ================== Child Data ==================
class ChildData extends Equatable {
  final String? fullName;
  final DateTime? age;
  final String? gender;
  final String? healthStatus;
  final String? schoolGrade;
  final String? studyStatus;
  final String? studyDocument;
  final String? notes;

  const ChildData({
    this.fullName,
    this.age,
    this.schoolGrade,
    this.studyStatus,
    this.studyDocument,
    this.notes,
    this.gender,
    this.healthStatus,
  });

  static const _undefined = Object();

  bool get canUploadStudyDocument =>
      (studyStatus == "مستمر في الدراسة" || studyStatus == "راسب في صفه");

  ChildData copyWith({
    Object? fullName = _undefined,
    Object? age = _undefined,
    Object? gender = _undefined,
    Object? schoolGrade = _undefined,
    Object? studyStatus = _undefined,
    Object? studyDocument = _undefined,
    Object? notes = _undefined,
    Object? healthStatus = _undefined,
  }) {
    return ChildData(
      fullName: identical(fullName, _undefined)
          ? this.fullName
          : fullName as String?,
      age: identical(age, _undefined) ? this.age : age as DateTime?,
      schoolGrade: identical(schoolGrade, _undefined)
          ? this.schoolGrade
          : schoolGrade as String?,
      studyStatus: identical(studyStatus, _undefined)
          ? this.studyStatus
          : studyStatus as String?,
      studyDocument: identical(studyDocument, _undefined)
          ? this.studyDocument
          : studyDocument as String?,
      notes: identical(notes, _undefined) ? this.notes : notes as String?,
      gender: identical(gender, _undefined) ? this.gender : gender as String?,
      healthStatus: identical(healthStatus, _undefined)
          ? this.healthStatus
          : healthStatus as String?,
    );
  }

  @override
  List<Object?> get props => [
    fullName,
    age,
    schoolGrade,
    studyStatus,
    studyDocument,
    notes,
    gender,
    healthStatus,
  ];
}

/// ================== Family Info ==================
class FamilyInfo extends Equatable {
  final String? address;
  final String? residencePlace;
  final String? propertyType;
  final int? sector;
  final String? residenceCondition;
  final String? landNum;
  final String? bookNum;
  final String? notes;

  const FamilyInfo({
    this.landNum,
    this.address,
    this.residencePlace,
    this.propertyType,
    this.residenceCondition,
    this.bookNum,
    this.sector,
    this.notes,
  });

  static const _undefined = Object();

  FamilyInfo copyWith({
    Object? address = _undefined,
    Object? residencePlace = _undefined,
    Object? propertyType = _undefined,
    Object? sector = _undefined,
    Object? residenceCondition = _undefined,
    Object? landNum = _undefined,
    Object? bookNum = _undefined,
    Object? notes = _undefined,
  }) {
    return FamilyInfo(
      address: identical(address, _undefined)
          ? this.address
          : address as String?,
      residencePlace: identical(residencePlace, _undefined)
          ? this.residencePlace
          : residencePlace as String?,
      propertyType: identical(propertyType, _undefined)
          ? this.propertyType
          : propertyType as String?,
      residenceCondition: identical(residenceCondition, _undefined)
          ? this.residenceCondition
          : residenceCondition as String?,
      landNum: identical(landNum, _undefined)
          ? this.landNum
          : landNum as String?,
      bookNum: identical(bookNum, _undefined)
          ? this.bookNum
          : bookNum as String?,
      sector: identical(sector, _undefined) ? this.sector : sector as int?,
      notes: identical(notes, _undefined) ? this.notes : notes as String?,
    );
  }

  @override
  List<Object?> get props => [
    address,
    residencePlace,
    propertyType,
    residenceCondition,
    landNum,
    bookNum,
    sector,
    notes,
  ];
}

/// ================== Family Files ==================
class FamilyFiles extends Equatable {
  final String? familyBook;
  final String? rentalContract;
  final String? deathCertificate;
  final String? idCard;
  final String? otherFiles;

  const FamilyFiles({
    this.familyBook,
    this.rentalContract,
    this.deathCertificate,
    this.idCard,
    this.otherFiles,
  });

  static const _undefined = Object();

  FamilyFiles copyWith({
    Object? familyBook = _undefined,
    Object? rentalContract = _undefined,
    Object? deathCertificate = _undefined,
    Object? idCard = _undefined,
    Object? otherFiles = _undefined,
  }) {
    return FamilyFiles(
      familyBook: identical(familyBook, _undefined)
          ? this.familyBook
          : familyBook as String?,
      rentalContract: identical(rentalContract, _undefined)
          ? this.rentalContract
          : rentalContract as String?,
      deathCertificate: identical(deathCertificate, _undefined)
          ? this.deathCertificate
          : deathCertificate as String?,
      idCard: identical(idCard, _undefined) ? this.idCard : idCard as String?,
      otherFiles: identical(otherFiles, _undefined)
          ? this.otherFiles
          : otherFiles as String?,
    );
  }

  @override
  List<Object?> get props => [
    familyBook,
    rentalContract,
    deathCertificate,
    idCard,
    otherFiles,
  ];
}

enum FormStatus { initial, loading, success, error }

/// ================== Family Form State ==================
class FamilyFormState extends Equatable {
  final MotherData mother;
  final FatherData father;
  final GuardianData? guardian;
  final SponsorData? sponsor;
  final FamilyInfo familyInfo;
  final List<ChildData> children;
  final int numberOfChildren;
  final FamilyFiles familyFiles;

  // UI flags
  final bool showMotherDeathReason;
  final bool showFatherDeathReason;

  final FormStatus status;
  final String? errorMessage;

  const FamilyFormState({
    this.mother = const MotherData(),
    this.father = const FatherData(),
    this.guardian,
    this.sponsor,
    this.familyInfo = const FamilyInfo(),
    this.children = const [],
    this.numberOfChildren = 0,
    this.familyFiles = const FamilyFiles(),
    this.showMotherDeathReason = false,
    this.showFatherDeathReason = false,
    this.status = FormStatus.initial,
    this.errorMessage,
  });

  static const _undefined = Object();

  FamilyFormState copyWith({
    Object? mother = _undefined,
    Object? father = _undefined,
    Object? guardian = _undefined,
    Object? sponsor = _undefined,
    Object? familyInfo = _undefined,
    Object? children = _undefined,
    Object? numberOfChildren = _undefined,
    Object? familyFiles = _undefined,
    Object? showMotherDeathReason = _undefined,
    Object? showFatherDeathReason = _undefined,
    Object? status = _undefined,
    Object? errorMessage = _undefined,
  }) {
    return FamilyFormState(
      mother: identical(mother, _undefined)
          ? this.mother
          : mother as MotherData,
      father: identical(father, _undefined)
          ? this.father
          : father as FatherData,
      guardian: identical(guardian, _undefined)
          ? this.guardian
          : guardian as GuardianData?,
      sponsor: identical(sponsor, _undefined)
          ? this.sponsor
          : sponsor as SponsorData?,
      familyInfo: identical(familyInfo, _undefined)
          ? this.familyInfo
          : familyInfo as FamilyInfo,
      children: identical(children, _undefined)
          ? this.children
          : children as List<ChildData>,
      numberOfChildren: identical(numberOfChildren, _undefined)
          ? this.numberOfChildren
          : numberOfChildren as int,
      familyFiles: identical(familyFiles, _undefined)
          ? this.familyFiles
          : familyFiles as FamilyFiles,
      showMotherDeathReason: identical(showMotherDeathReason, _undefined)
          ? this.showMotherDeathReason
          : showMotherDeathReason as bool,
      showFatherDeathReason: identical(showFatherDeathReason, _undefined)
          ? this.showFatherDeathReason
          : showFatherDeathReason as bool,
      status: identical(status, _undefined)
          ? this.status
          : status as FormStatus,
      errorMessage: identical(errorMessage, _undefined)
          ? this.errorMessage
          : errorMessage as String?,
    );
  }

  bool get showGuardianPage {
    final motherIsGuardian = mother.isGuardian ?? false;
    final fatherIsGuardian = father.isGuardian ?? false;
    return !(motherIsGuardian || fatherIsGuardian);
  }

  bool get showIsGuardianSponsor {
    final motherIsSponsor = mother.isSponsor ?? false;
    final fatherISponsor = father.isSponsor ?? false;
    return !(motherIsSponsor || fatherISponsor);
  }

  bool get showIsThereSponsor {
    final motherIsSponsor = mother.isSponsor ?? false;
    final fatherISponsor = father.isSponsor ?? false;
    final guradianIsSponsor = guardian?.isSponsor ?? false;
    return !(motherIsSponsor || fatherISponsor || guradianIsSponsor);
  }

  bool get showSponsorPage {
    final sponsorIsSponsor = sponsor?.isSponsor ?? false;
    return (sponsorIsSponsor);
  }

  @override
  List<Object?> get props => [
    mother,
    father,
    guardian,
    sponsor,
    familyInfo,
    children,
    numberOfChildren,
    familyFiles,
    showMotherDeathReason,
    showFatherDeathReason,
    showIsGuardianSponsor,
    showIsThereSponsor,
    showGuardianPage,
    showSponsorPage,
    status,
    errorMessage,
  ];
}
