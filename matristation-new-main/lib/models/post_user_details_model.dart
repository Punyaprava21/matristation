class PostUserDetailsModel {
  int? id;
  int? userId;
  String? fullName;
  String? gender;
  String? height;
  String? weight;
  String? chest;
  String? waist;
  String? marital_status;
  int? noOfChildren;
  String? isChildrenLiving;
  String? profileCreatedFor;
  String? bloodGroup;
  String? specsLenses;
  String? anyDisability;
  String? disabilityName;
  String? dob;
  int? age;
  String? birthPlace;
  String? nakshatraStar;
  String? rasiMoon;
  String? mangalik;
  String? horoscopeVisible;
  String? mobileNumber;
  String? alternativePhoneNo;
  String? isWhatsappAvailable;
  String? isVerified;
  String? email;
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

  // ✅ Family Details
  String? fathersName;
  String? fathersOccupation;
  String? mothersName;
  String? mothersOccupation;
  int? noOfBrothers;
  String? brothersMaritalStatus;
  int? noOfSisters;
  String? sistersMaritalStatus;
  String? familyType;
  String? familyValue;
  String? familyIncome;

  // Properties
  String? agriculturalLand;
  String? houseBuilding;
  String? commercialComplex;
  String? twoWheelers;
  String? threeWheelers;
  String? fourWheelers;

  // Misc
  String? aboutYourself;
  String? documentsForVerification;
  String? documentNo;
  String? createdAt;
  String? updatedAt;

  final String? bodyType;
  final String? complexion;
  final String? eatingHabit;
  final String? smokeHabit;
  final String? drinkHabit;
  final String? hobbies;
  final String? interests;
  final String? languagesKnown;

  PostUserDetailsModel({
    this.id,
    this.userId,
    this.fullName,
    this.gender,
    this.height,
    this.weight,
    this.chest,
    this.waist,
    this.marital_status,
    this.noOfChildren,
    this.isChildrenLiving,
    this.profileCreatedFor,
    this.bloodGroup,
    this.specsLenses,
    this.anyDisability,
    this.disabilityName,
    this.dob,
    this.age,
    this.birthPlace,
    this.nakshatraStar,
    this.rasiMoon,
    this.mangalik,
    this.horoscopeVisible,
    this.mobileNumber,
    this.alternativePhoneNo,
    this.isWhatsappAvailable,
    this.isVerified,
    this.email,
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
    this.updatedAt,
  });

  factory PostUserDetailsModel.fromJson(Map<String, dynamic> json) {
    return PostUserDetailsModel(
      id: json['id'],
      userId: json['user_id'],
      fullName: json['full_name'],
      gender: json['gender'],
      height: json['height'],
      weight: json['weight'],
      chest: json['chest'],
      waist: json['waist'],
      marital_status: json['marital_status'],
      noOfChildren: json['no_of_children'],
      isChildrenLiving: json['is_children_living'],
      profileCreatedFor: json['profile_created_for'],
      bloodGroup: json['blood_group'],
      specsLenses: json['specs_lenses'],
      anyDisability: json['any_disability'],
      disabilityName: json['disability_name'],
      dob: json['dob'],
      age: json['age'],
      birthPlace: json['birthplace'],
      nakshatraStar: json['nakshatra_star'],
      rasiMoon: json['rasi_moon'],
      mangalik: json['mangalik'],
      horoscopeVisible: json['horoscope_visible'],
      mobileNumber: json['mobile_number'],
      alternativePhoneNo: json['alternative_phone_no'],
      isWhatsappAvailable: json['is_whatsapp_available'],
      isVerified: json['is_verified'],
      email: json['email'],
      facebookId: json['facebook_id'],
      religion: json['religion'],
      caste: json['caste'],
      subCaste: json['sub_caste'],
      gotra: json['gotra'],
      motherTongue: json['mother_tongue'],
      country: json['country'],
      state: json['state'],
      cityDistrict: json['city_district'],
      pincode: json['pincode'],
      citizenship: json['citizenship'],
      presentAddressLongitude: json['present_address_longitude'],
      presentAddressLatitude: json['present_address_latitude'],
      willingToAbroadOrRelocate: json['willing_to_abroad_or_relocate'],
      highestQualification: json['highest_qualification'],
      instituteName: json['institute_name'],
      additionalDegrees: json['additional_degrees'],
      employedIn: json['employed_in'],
      organization: json['organization'],
      designation: json['designation'],
      currencyType: json['currency_type'],
      annualIncome: json['annual_income'],
      isIncomeVisible: json['is_income_visible'],
      fathersName: json['fathers_name'],
      fathersOccupation: json['fathers_occupation'],
      mothersName: json['mothers_name'],
      mothersOccupation: json['mothers_occupation'],
      noOfBrothers: json['no_of_brothers'],
      brothersMaritalStatus: json['brothers_marital_status'],
      noOfSisters: json['no_of_sisters'],
      sistersMaritalStatus: json['sisters_marital_status'],
      familyType: json['family_type'],
      familyValue: json['family_value'],
      familyIncome: json['family_income'],
      bodyType: json['body_type'],
      complexion: json['complexion'],
      eatingHabit: json['eating_habit'],
      smokeHabit: json['smoke_habit'],
      drinkHabit: json['drink_habit'],
      hobbies: json['hobbies'],
      interests: json['interests'],
      languagesKnown: json['languages_known'],
      agriculturalLand: json['agricultural_land'],
      houseBuilding: json['house_building'],
      commercialComplex: json['commercial_complex'],
      twoWheelers: json['two_wheelers'],
      threeWheelers: json['three_wheelers'],
      fourWheelers: json['four_wheelers'],
      aboutYourself: json['about_yourself'],
      documentsForVerification: json['documents_for_verification'],
      documentNo: json['document_no'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'full_name': fullName,
      'gender': gender,
      'height': height,
      'weight': weight,
      'chest': chest,
      'waist': waist,
      'marital_status': marital_status,
      'no_of_children': noOfChildren,
      'is_children_living': isChildrenLiving,
      'profile_created_for': profileCreatedFor,
      'blood_group': bloodGroup,
      'specs_lenses': specsLenses,
      'any_disability': anyDisability,
      'disability_name': disabilityName,
      'dob': dob,
      'age': age,
      'birthplace': birthPlace,
      'nakshatra_star': nakshatraStar,
      'rasi_moon': rasiMoon,
      'mangalik': mangalik,
      'horoscope_visible': horoscopeVisible,
      'mobile_number': mobileNumber,
      'alternative_phone_no': alternativePhoneNo,
      'is_whatsapp_available': isWhatsappAvailable,
      'is_verified': isVerified,
      'email': email,
      'facebook_id': facebookId,
      'religion': religion,
      'caste': caste,
      'sub_caste': subCaste,
      'gotra': gotra,
      'mother_tongue': motherTongue,
      'country': country,
      'state': state,
      'city_district': cityDistrict,
      'pincode': pincode,
      'citizenship': citizenship,
      'present_address_latitude': presentAddressLatitude,
      'present_address_longitude': presentAddressLongitude,
      'willing_to_abroad_or_relocate': willingToAbroadOrRelocate,
      'highest_qualification': highestQualification,
      'institute_name': instituteName,
      'additional_degrees': additionalDegrees,
      'employed_in': employedIn,
      'organization': organization,
      'designation': designation,
      'currency_type': currencyType,
      'annual_income': annualIncome,
      'is_income_visible': isIncomeVisible,

      // ✅ Family details added
      'fathers_name': fathersName,
      'fathers_occupation': fathersOccupation,
      'mothers_name': mothersName,
      'mothers_occupation': mothersOccupation,
      'no_of_brothers': noOfBrothers,
      'brothers_marital_status': brothersMaritalStatus,
      'no_of_sisters': noOfSisters,
      'sisters_marital_status': sistersMaritalStatus,
      'family_type': familyType,
      'family_value': familyValue,
      'family_income': familyIncome,

      'body_type': bodyType,
      'complexion': complexion,
      'eating_habit': eatingHabit,

      'agricultural_land': agriculturalLand,
      'house_building': houseBuilding,
      'commercial_complex': commercialComplex,
      'two_wheelers': twoWheelers,
      'three_wheelers': threeWheelers,
      'four_wheelers': fourWheelers,

      'about_yourself': aboutYourself,
      'documents_for_verification': documentsForVerification,
      'document_no': documentNo,
      'created_at': createdAt,
      'updated_at': updatedAt,

      "smoke_habit": smokeHabit ?? '',
      "drink_habit": drinkHabit ?? '',
      "hobbies": hobbies ?? '',
      "interests": interests ?? '',
      "languages_known": languagesKnown ?? '',
    }..removeWhere((key, value) => value == null);
  }
}
