import 'package:equatable/equatable.dart';

/// Member entity representing a gym member
class Member extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? photoUrl;
  final DateTime dateOfBirth;
  final String gender;
  final String address;
  final String? emergencyContact;
  final String? membershipId;
  final String membershipStatus;
  final DateTime? membershipExpiryDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Member({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.photoUrl,
    required this.dateOfBirth,
    required this.gender,
    required this.address,
    this.emergencyContact,
    this.membershipId,
    required this.membershipStatus,
    this.membershipExpiryDate,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Check if membership is active
  bool get isMembershipActive => membershipStatus == 'active';

  /// Check if membership is expired
  bool get isMembershipExpired {
    if (membershipExpiryDate == null) return false;
    return membershipExpiryDate!.isBefore(DateTime.now());
  }

  /// Get days until membership expiry
  int? get daysUntilExpiry {
    if (membershipExpiryDate == null) return null;
    return membershipExpiryDate!.difference(DateTime.now()).inDays;
  }

  /// Calculate age
  int get age {
    final now = DateTime.now();
    int age = now.year - dateOfBirth.year;
    if (now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }
    return age;
  }

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        phone,
        photoUrl,
        dateOfBirth,
        gender,
        address,
        emergencyContact,
        membershipId,
        membershipStatus,
        membershipExpiryDate,
        createdAt,
        updatedAt,
      ];
}
