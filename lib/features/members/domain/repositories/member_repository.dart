import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/member.dart';

/// Repository contract for member operations
abstract class MemberRepository {
  /// Get all members with optional filters
  Future<Either<Failure, List<Member>>> getMembers({
    int? page,
    int? limit,
    String? searchQuery,
    String? membershipStatus,
  });

  /// Get a single member by ID
  Future<Either<Failure, Member>> getMemberById(String id);

  /// Add a new member
  Future<Either<Failure, Member>> addMember(Member member);

  /// Update an existing member
  Future<Either<Failure, Member>> updateMember(Member member);

  /// Delete a member
  Future<Either<Failure, void>> deleteMember(String id);

  /// Search members by name or email
  Future<Either<Failure, List<Member>>> searchMembers(String query);

  /// Get members with expiring memberships
  Future<Either<Failure, List<Member>>> getExpiringMemberships(int daysThreshold);

  /// Get member statistics
  Future<Either<Failure, Map<String, dynamic>>> getMemberStats();
}
