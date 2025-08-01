// models/partner_preference_model.dart

class PartnerPreference {
  final int id;
  final String userId;
  final String ageFrom;
  final String ageTo;
  final String heightFrom;
  final String heightTo;
  final String maritalStatus;
  final bool haveChildren;
  final String motherTongue;
  final String physicalStatus;
  final String religion;
  final String caste;
  final String subCaste;
  final String nakshatra;
  final String dosham;
  final String education;
  final String employmentType;
  final String annualIncome;
  final String country;
  final String state;
  final String cityDistrict;
  final String eatingHabit;
  final String smokingHabit;
  final String drinkingHabit;
  final String lifestyleHabit;
  final String expectation;

  PartnerPreference({
    required this.id,
    required this.userId,
    required this.ageFrom,
    required this.ageTo,
    required this.heightFrom,
    required this.heightTo,
    required this.maritalStatus,
    required this.haveChildren,
    required this.motherTongue,
    required this.physicalStatus,
    required this.religion,
    required this.caste,
    required this.subCaste,
    required this.nakshatra,
    required this.dosham,
    required this.education,
    required this.employmentType,
    required this.annualIncome,
    required this.country,
    required this.state,
    required this.cityDistrict,
    required this.eatingHabit,
    required this.smokingHabit,
    required this.drinkingHabit,
    required this.lifestyleHabit,
    required this.expectation,
  });

  factory PartnerPreference.fromJson(Map<String, dynamic> json) {
    return PartnerPreference(
      id: json['id'],
      userId: json['user_id'],
      ageFrom: json['age_from'],
      ageTo: json['age_to'],
      heightFrom: json['height_from'],
      heightTo: json['height_to'],
      maritalStatus: json['marital_status'],
      haveChildren: json['have_children'],
      motherTongue: json['mother_tongue'],
      physicalStatus: json['physical_status'],
      religion: json['religion'],
      caste: json['caste'],
      subCaste: json['sub_caste'],
      nakshatra: json['nakshatra'],
      dosham: json['dosham'],
      education: json['education'],
      employmentType: json['employment_type'],
      annualIncome: json['annual_income'],
      country: json['country'],
      state: json['state'],
      cityDistrict: json['city_district'],
      eatingHabit: json['eating_habit'],
      smokingHabit: json['smoking_habit'],
      drinkingHabit: json['drinking_habit'],
      lifestyleHabit: json['lifestyle_habit'],
      expectation: json['expectation'],
    );
  }
}
