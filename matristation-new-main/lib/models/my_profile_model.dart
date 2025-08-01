class MyProfileModel {
  String? message;
  UserDetails? userDetails;
  PartnerPreferences? partnerPreferences;
  double? completionPercentage;
  String? role;

  MyProfileModel(
      {this.message,
        this.userDetails,
        this.partnerPreferences,
        this.completionPercentage,
        this.role});

  MyProfileModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];

    userDetails = (json['user_details'] != null && json['user_details'] is Map<String, dynamic>)
        ? UserDetails.fromJson(json['user_details'])
        : null;

    partnerPreferences = (json['partner_preferences'] != null && json['partner_preferences'] is Map<String, dynamic>)
        ? PartnerPreferences.fromJson(json['partner_preferences'])
        : null;

    completionPercentage = json['completion_percentage']?.toDouble();
    role = json['role'];
  }



  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.userDetails != null) {
      data['user_details'] = this.userDetails!.toJson();
    }
    if (this.partnerPreferences != null) {
      data['partner_preferences'] = this.partnerPreferences!.toJson();
    }
    data['completion_percentage'] = this.completionPercentage;
    data['role'] = this.role;
    return data;
  }
}

class UserDetails {
  int? id;
  String? userId;
  String? fullName;
  String? gender;
  String? height;
  String? weight;
  String? chest;
  String? waist;
  String? maritalStatus;
  String? noOfChildren;
  String? isChildrenLiving;
  String? profileCreatedFor;
  String? bloodGroup;
  String? specsLenses;
  String? anyDisability;
  String? disabilityName;
  String? dob;
  String? age;
  String? birthplace;
  String? nakshatraStar;
  String? rasiMoon;
  String? mangalik;
  String? horoscopeVisible;
  String? alternativePhoneNo;
  String? isWhatsappAvailable;
  String? isVerified;
  String? facebookId;
  String? religion;
  String? caste;
  String? subCaste;
  String? gotra;
  String? motherTongue;
  String? country;
  String? state;
  String? cityDistrict;
  String? pincode;
  String? citizenship;
  String? presentAddressLongitude;
  String? presentAddressLatitude;
  String? willingToAbroadOrRelocate;
  String? highestQualification;
  String? instituteName;
  String? additionalDegrees;
  String? employedIn;
  String? organization;
  String? designation;
  String? currencyType;
  String? annualIncome;
  String? isIncomeVisible;
  String? fathersName;
  String? fathersOccupation;
  String? mothersName;
  String? mothersOccupation;
  String? noOfBrothers;
  String? brothersMaritalStatus;
  String? noOfSisters;
  String? sistersMaritalStatus;
  String? familyType;
  String? familyValue;
  String? familyIncome;
  String? bodyType;
  String? complexion;
  String? eatingHabit;
  String? smokeHabit;
  String? drinkHabit;
  String? hobbies;
  String? interests;
  String? languagesKnown;
  String? agriculturalLand;
  String? houseBuilding;
  String? commercialComplex;
  String? twoWheelers;
  String? threeWheelers;
  String? fourWheelers;
  String? aboutYourself;
  String? documentsForVerification;
  String? documentNo;
  String? createdAt;
  String? updatedAt;

  UserDetails(
      {this.id,
        this.userId,
        this.fullName,
        this.gender,
        this.height,
        this.weight,
        this.chest,
        this.waist,
        this.maritalStatus,
        this.noOfChildren,
        this.isChildrenLiving,
        this.profileCreatedFor,
        this.bloodGroup,
        this.specsLenses,
        this.anyDisability,
        this.disabilityName,
        this.dob,
        this.age,
        this.birthplace,
        this.nakshatraStar,
        this.rasiMoon,
        this.mangalik,
        this.horoscopeVisible,
        this.alternativePhoneNo,
        this.isWhatsappAvailable,
        this.isVerified,
        this.facebookId,
        this.religion,
        this.caste,
        this.subCaste,
        this.gotra,
        this.motherTongue,
        this.country,
        this.state,
        this.cityDistrict,
        this.pincode,
        this.citizenship,
        this.presentAddressLongitude,
        this.presentAddressLatitude,
        this.willingToAbroadOrRelocate,
        this.highestQualification,
        this.instituteName,
        this.additionalDegrees,
        this.employedIn,
        this.organization,
        this.designation,
        this.currencyType,
        this.annualIncome,
        this.isIncomeVisible,
        this.fathersName,
        this.fathersOccupation,
        this.mothersName,
        this.mothersOccupation,
        this.noOfBrothers,
        this.brothersMaritalStatus,
        this.noOfSisters,
        this.sistersMaritalStatus,
        this.familyType,
        this.familyValue,
        this.familyIncome,
        this.bodyType,
        this.complexion,
        this.eatingHabit,
        this.smokeHabit,
        this.drinkHabit,
        this.hobbies,
        this.interests,
        this.languagesKnown,
        this.agriculturalLand,
        this.houseBuilding,
        this.commercialComplex,
        this.twoWheelers,
        this.threeWheelers,
        this.fourWheelers,
        this.aboutYourself,
        this.documentsForVerification,
        this.documentNo,
        this.createdAt,
        this.updatedAt});

  UserDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    fullName = json['full_name'];
    gender = json['gender'];
    height = json['height'];
    weight = json['weight'];
    chest = json['chest'];
    waist = json['waist'];
    maritalStatus = json['marital_status'];
    noOfChildren = json['no_of_children'];
    isChildrenLiving = json['is_children_living'];
    profileCreatedFor = json['profile_created_for'];
    bloodGroup = json['blood_group'];
    specsLenses = json['specs_lenses'];
    anyDisability = json['any_disability'];
    disabilityName = json['disability_name'];
    dob = json['dob'];
    age = json['age'];
    birthplace = json['birthplace'];
    nakshatraStar = json['nakshatra_star'];
    rasiMoon = json['rasi_moon'];
    mangalik = json['mangalik'];
    horoscopeVisible = json['horoscope_visible'];
    alternativePhoneNo = json['alternative_phone_no'];
    isWhatsappAvailable = json['is_whatsapp_available'];
    isVerified = json['is_verified'];
    facebookId = json['facebook_id'];
    religion = json['religion'];
    caste = json['caste'];
    subCaste = json['sub_caste'];
    gotra = json['gotra'];
    motherTongue = json['mother_tongue'];
    country = json['country'];
    state = json['state'];
    cityDistrict = json['city_district'];
    pincode = json['pincode'];
    citizenship = json['citizenship'];
    presentAddressLongitude = json['present_address_longitude'];
    presentAddressLatitude = json['present_address_latitude'];
    willingToAbroadOrRelocate = json['willing_to_abroad_or_relocate'];
    highestQualification = json['highest_qualification'];
    instituteName = json['institute_name'];
    additionalDegrees = json['additional_degrees'];
    employedIn = json['employed_in'];
    organization = json['organization'];
    designation = json['designation'];
    currencyType = json['currency_type'];
    annualIncome = json['annual_income'];
    isIncomeVisible = json['is_income_visible'];
    fathersName = json['fathers_name'];
    fathersOccupation = json['fathers_occupation'];
    mothersName = json['mothers_name'];
    mothersOccupation = json['mothers_occupation'];
    noOfBrothers = json['no_of_brothers'];
    brothersMaritalStatus = json['brothers_marital_status'];
    noOfSisters = json['no_of_sisters'];
    sistersMaritalStatus = json['sisters_marital_status'];
    familyType = json['family_type'];
    familyValue = json['family_value'];
    familyIncome = json['family_income'];
    bodyType = json['body_type'];
    complexion = json['complexion'];
    eatingHabit = json['eating_habit'];
    smokeHabit = json['smoke_habit'];
    drinkHabit = json['drink_habit'];
    hobbies = json['hobbies'];
    interests = json['interests'];
    languagesKnown = json['languages_known'];
    agriculturalLand = json['agricultural_land'];
    houseBuilding = json['house_building'];
    commercialComplex = json['commercial_complex'];
    twoWheelers = json['two_wheelers'];
    threeWheelers = json['three_wheelers'];
    fourWheelers = json['four_wheelers'];
    aboutYourself = json['about_yourself'];
    documentsForVerification = json['documents_for_verification'];
    documentNo = json['document_no'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['full_name'] = this.fullName;
    data['gender'] = this.gender;
    data['height'] = this.height;
    data['weight'] = this.weight;
    data['chest'] = this.chest;
    data['waist'] = this.waist;
    data['marital_status'] = this.maritalStatus;
    data['no_of_children'] = this.noOfChildren;
    data['is_children_living'] = this.isChildrenLiving;
    data['profile_created_for'] = this.profileCreatedFor;
    data['blood_group'] = this.bloodGroup;
    data['specs_lenses'] = this.specsLenses;
    data['any_disability'] = this.anyDisability;
    data['disability_name'] = this.disabilityName;
    data['dob'] = this.dob;
    data['age'] = this.age;
    data['birthplace'] = this.birthplace;
    data['nakshatra_star'] = this.nakshatraStar;
    data['rasi_moon'] = this.rasiMoon;
    data['mangalik'] = this.mangalik;
    data['horoscope_visible'] = this.horoscopeVisible;
    data['alternative_phone_no'] = this.alternativePhoneNo;
    data['is_whatsapp_available'] = this.isWhatsappAvailable;
    data['is_verified'] = this.isVerified;
    data['facebook_id'] = this.facebookId;
    data['religion'] = this.religion;
    data['caste'] = this.caste;
    data['sub_caste'] = this.subCaste;
    data['gotra'] = this.gotra;
    data['mother_tongue'] = this.motherTongue;
    data['country'] = this.country;
    data['state'] = this.state;
    data['city_district'] = this.cityDistrict;
    data['pincode'] = this.pincode;
    data['citizenship'] = this.citizenship;
    data['present_address_longitude'] = this.presentAddressLongitude;
    data['present_address_latitude'] = this.presentAddressLatitude;
    data['willing_to_abroad_or_relocate'] = this.willingToAbroadOrRelocate;
    data['highest_qualification'] = this.highestQualification;
    data['institute_name'] = this.instituteName;
    data['additional_degrees'] = this.additionalDegrees;
    data['employed_in'] = this.employedIn;
    data['organization'] = this.organization;
    data['designation'] = this.designation;
    data['currency_type'] = this.currencyType;
    data['annual_income'] = this.annualIncome;
    data['is_income_visible'] = this.isIncomeVisible;
    data['fathers_name'] = this.fathersName;
    data['fathers_occupation'] = this.fathersOccupation;
    data['mothers_name'] = this.mothersName;
    data['mothers_occupation'] = this.mothersOccupation;
    data['no_of_brothers'] = this.noOfBrothers;
    data['brothers_marital_status'] = this.brothersMaritalStatus;
    data['no_of_sisters'] = this.noOfSisters;
    data['sisters_marital_status'] = this.sistersMaritalStatus;
    data['family_type'] = this.familyType;
    data['family_value'] = this.familyValue;
    data['family_income'] = this.familyIncome;
    data['body_type'] = this.bodyType;
    data['complexion'] = this.complexion;
    data['eating_habit'] = this.eatingHabit;
    data['smoke_habit'] = this.smokeHabit;
    data['drink_habit'] = this.drinkHabit;
    data['hobbies'] = this.hobbies;
    data['interests'] = this.interests;
    data['languages_known'] = this.languagesKnown;
    data['agricultural_land'] = this.agriculturalLand;
    data['house_building'] = this.houseBuilding;
    data['commercial_complex'] = this.commercialComplex;
    data['two_wheelers'] = this.twoWheelers;
    data['three_wheelers'] = this.threeWheelers;
    data['four_wheelers'] = this.fourWheelers;
    data['about_yourself'] = this.aboutYourself;
    data['documents_for_verification'] = this.documentsForVerification;
    data['document_no'] = this.documentNo;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class PartnerPreferences {
  int? id;
  String? userId;
  String? ageFrom;
  String? ageTo;
  String? heightFrom;
  String? heightTo;
  String? maritalStatus;
  bool? haveChildren;
  String? motherTongue;
  String? physicalStatus;
  String? religion;
  String? caste;
  String? subCaste;
  String? nakshatra;
  String? dosham;
  String? education;
  String? employmentType;
  String? annualIncome;
  String? country;
  String? state;
  String? cityDistrict;
  String? eatingHabit;
  String? smokingHabit;
  String? drinkingHabit;
  String? lifestyleHabit;
  String? expectation;
  String? createdAt;
  String? updatedAt;

  PartnerPreferences(
      {this.id,
        this.userId,
        this.ageFrom,
        this.ageTo,
        this.heightFrom,
        this.heightTo,
        this.maritalStatus,
        this.haveChildren,
        this.motherTongue,
        this.physicalStatus,
        this.religion,
        this.caste,
        this.subCaste,
        this.nakshatra,
        this.dosham,
        this.education,
        this.employmentType,
        this.annualIncome,
        this.country,
        this.state,
        this.cityDistrict,
        this.eatingHabit,
        this.smokingHabit,
        this.drinkingHabit,
        this.lifestyleHabit,
        this.expectation,
        this.createdAt,
        this.updatedAt});

  PartnerPreferences.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    ageFrom = json['age_from'];
    ageTo = json['age_to'];
    heightFrom = json['height_from'];
    heightTo = json['height_to'];
    maritalStatus = json['marital_status'];
    haveChildren = json['have_children'];
    motherTongue = json['mother_tongue'];
    physicalStatus = json['physical_status'];
    religion = json['religion'];
    caste = json['caste'];
    subCaste = json['sub_caste'];
    nakshatra = json['nakshatra'];
    dosham = json['dosham'];
    education = json['education'];
    employmentType = json['employment_type'];
    annualIncome = json['annual_income'];
    country = json['country'];
    state = json['state'];
    cityDistrict = json['city_district'];
    eatingHabit = json['eating_habit'];
    smokingHabit = json['smoking_habit'];
    drinkingHabit = json['drinking_habit'];
    lifestyleHabit = json['lifestyle_habit'];
    expectation = json['expectation'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['age_from'] = this.ageFrom;
    data['age_to'] = this.ageTo;
    data['height_from'] = this.heightFrom;
    data['height_to'] = this.heightTo;
    data['marital_status'] = this.maritalStatus;
    data['have_children'] = this.haveChildren;
    data['mother_tongue'] = this.motherTongue;
    data['physical_status'] = this.physicalStatus;
    data['religion'] = this.religion;
    data['caste'] = this.caste;
    data['sub_caste'] = this.subCaste;
    data['nakshatra'] = this.nakshatra;
    data['dosham'] = this.dosham;
    data['education'] = this.education;
    data['employment_type'] = this.employmentType;
    data['annual_income'] = this.annualIncome;
    data['country'] = this.country;
    data['state'] = this.state;
    data['city_district'] = this.cityDistrict;
    data['eating_habit'] = this.eatingHabit;
    data['smoking_habit'] = this.smokingHabit;
    data['drinking_habit'] = this.drinkingHabit;
    data['lifestyle_habit'] = this.lifestyleHabit;
    data['expectation'] = this.expectation;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}