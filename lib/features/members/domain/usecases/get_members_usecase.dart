import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/member.dart';
import '../repositories/member_repository.dart';

/// Use case for getting all members
class GetMembersUseCase {
  final MemberRepository repository;

  GetMembersUseCase(this.repository);

  /// Execute the use case
  Future<Either<Failure, List<Member>>> call(GetMembersParams params) async {
    return await repository.getMembers(
      page: params.page,
      limit: params.limit,
      searchQuery: params.searchQuery,
      membershipStatus: params.membershipStatus,
    );
  }
}

/// Parameters for getting members
class GetMembersParams {
  final int? page;
  final int? limit;
  final String? searchQuery;
  final String? membershipStatus;

  const GetMembersParams({
    this.page,
    this.limit,
    this.searchQuery,
    this.membershipStatus,
  });
}
