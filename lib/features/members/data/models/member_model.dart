import '../../domain/entities/member.dart';

/// Data model for Member with JSON serialization
class MemberModel extends Member {
  const MemberModel({
    required super.id,
    required super.name,
    required super.email,
    required super.phone,
    super.photoUrl,
    required super.dateOfBirth,
    required super.gender,
    required super.address,
    super.emergencyContact,
    super.membershipId,
    required super.membershipStatus,
    super.membershipExpiryDate,
    required super.createdAt,
    required super.updatedAt,
  });

  /// Create from JSON
  factory MemberModel.fromJson(Map<String, dynamic> json) {
    return MemberModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      photoUrl: json['photo_url'] as String?,
      dateOfBirth: DateTime.parse(json['date_of_birth'] as String),
      gender: json['gender'] as String,
      address: json['address'] as String,
      emergencyContact: json['emergency_contact'] as String?,
      membershipId: json['membership_id'] as String?,
      membershipStatus: json['membership_status'] as String,
      membershipExpiryDate: json['membership_expiry_date'] != null
          ? DateTime.parse(json['membership_expiry_date'] as String)
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'photo_url': photoUrl,
      'date_of_birth': dateOfBirth.toIso8601String(),
      'gender': gender,
      'address': address,
      'emergency_contact': emergencyContact,
      'membership_id': membershipId,
      'membership_status': membershipStatus,
      'membership_expiry_date': membershipExpiryDate?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  /// Create from Entity
  factory MemberModel.fromEntity(Member member) {
    return MemberModel(
      id: member.id,
      name: member.name,
      email: member.email,
      phone: member.phone,
      photoUrl: member.photoUrl,
      dateOfBirth: member.dateOfBirth,
      gender: member.gender,
      address: member.address,
      emergencyContact: member.emergencyContact,
      membershipId: member.membershipId,
      membershipStatus: member.membershipStatus,
      membershipExpiryDate: member.membershipExpiryDate,
      createdAt: member.createdAt,
      updatedAt: member.updatedAt,
    );
  }

  /// Convert to Entity
  Member toEntity() {
    return Member(
      id: id,
      name: name,
      email: email,
      phone: phone,
      photoUrl: photoUrl,
      dateOfBirth: dateOfBirth,
      gender: gender,
      address: address,
      emergencyContact: emergencyContact,
      membershipId: membershipId,
      membershipStatus: membershipStatus,
      membershipExpiryDate: membershipExpiryDate,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
