class IndustryProfessionalModel {
  final String? id;
  final String userDocumentID;
  final String nookID;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String fcmToken;
  final String profession;
  final double hourlyRate;
  final String company;
  final String designation;
  final String? profilePictureUrl;
  final String? bio;
  final List<String>? expertise;
  final List<String>? certifications;
  final String? linkedInProfile;
  final String? websiteUrl;
  final int yearsOfExperience;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isVerified;
  final bool isActive;

  IndustryProfessionalModel({
    this.id,
    required this.userDocumentID,
    required this.nookID,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.fcmToken,
    required this.profession,
    required this.company,
    required this.designation,
    required this.hourlyRate,
    this.profilePictureUrl,
    this.bio,
    this.expertise,
    this.certifications,
    this.linkedInProfile,
    this.websiteUrl,
    required this.yearsOfExperience,
    required this.createdAt,
    required this.updatedAt,
    this.isVerified = false,
    this.isActive = true,
  });

  // Create model from JSON
  factory IndustryProfessionalModel.fromJson(Map<String, dynamic> json) {
    return IndustryProfessionalModel(
      id: json['id'] as String?,
      userDocumentID: json['userDocumentID'] as String,
      nookID: json['nookID'] as String,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String,
      fcmToken: json['fcmToken'] as String,
      profession: json['profession'] as String,
      company: json['company'] as String,
      designation: json['designation'] as String,
      hourlyRate: json['hourlyRate'] as double,
      profilePictureUrl: json['profilePictureUrl'] as String?,
      bio: json['bio'] as String?,
      expertise:
          (json['expertise'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(),
      certifications:
          (json['certifications'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(),
      linkedInProfile: json['linkedInProfile'] as String?,
      websiteUrl: json['websiteUrl'] as String?,
      yearsOfExperience: json['yearsOfExperience'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isVerified: json['isVerified'] as bool? ?? false,
      isActive: json['isActive'] as bool? ?? true,
    );
  }

  // Convert model to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userDocumentID': userDocumentID,
      'nookID': nookID,
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'fcmToken': fcmToken,
      'profession': profession,
      'company': company,
      'designation': designation,
      'hourlyRate': hourlyRate,
      'profilePictureUrl': profilePictureUrl,
      'bio': bio,
      'expertise': expertise,
      'certifications': certifications,
      'linkedInProfile': linkedInProfile,
      'websiteUrl': websiteUrl,
      'yearsOfExperience': yearsOfExperience,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isVerified': isVerified,
      'isActive': isActive,
    };
  }

  // Copy with method for immutability
  IndustryProfessionalModel copyWith({
    String? id,
    String? userDocumentID,
    String? nookID,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? fcmToken,
    String? profession,
    String? company,
    String? designation,
    double? hourlyRate,
    String? profilePictureUrl,
    String? bio,
    List<String>? expertise,
    List<String>? certifications,
    String? linkedInProfile,
    String? websiteUrl,
    int? yearsOfExperience,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isVerified,
    bool? isActive,
  }) {
    return IndustryProfessionalModel(
      id: id ?? this.id,
      userDocumentID: userDocumentID ?? this.userDocumentID,
      nookID: nookID ?? this.nookID,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      fcmToken: fcmToken ?? this.fcmToken,
      profession: profession ?? this.profession,
      company: company ?? this.company,
      designation: designation ?? this.designation,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      profilePictureUrl: profilePictureUrl ?? this.profilePictureUrl,
      bio: bio ?? this.bio,
      expertise: expertise ?? this.expertise,
      certifications: certifications ?? this.certifications,
      linkedInProfile: linkedInProfile ?? this.linkedInProfile,
      websiteUrl: websiteUrl ?? this.websiteUrl,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
    );
  }
}
