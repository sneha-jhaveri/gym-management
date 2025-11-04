import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/member.dart';
import '../../domain/usecases/get_members_usecase.dart';

// Events
abstract class MemberEvent extends Equatable {
  const MemberEvent();

  @override
  List<Object?> get props => [];
}

class LoadMembers extends MemberEvent {
  final int? page;
  final int? limit;
  final String? searchQuery;
  final String? membershipStatus;

  const LoadMembers({
    this.page,
    this.limit,
    this.searchQuery,
    this.membershipStatus,
  });

  @override
  List<Object?> get props => [page, limit, searchQuery, membershipStatus];
}

class RefreshMembers extends MemberEvent {}

class SearchMembers extends MemberEvent {
  final String query;

  const SearchMembers(this.query);

  @override
  List<Object?> get props => [query];
}

// States
abstract class MemberState extends Equatable {
  const MemberState();

  @override
  List<Object?> get props => [];
}

class MemberInitial extends MemberState {}

class MemberLoading extends MemberState {}

class MemberLoaded extends MemberState {
  final List<Member> members;
  final bool hasMore;

  const MemberLoaded({
    required this.members,
    this.hasMore = false,
  });

  @override
  List<Object?> get props => [members, hasMore];
}

class MemberError extends MemberState {
  final String message;

  const MemberError(this.message);

  @override
  List<Object?> get props => [message];
}

// BLoC
class MemberBloc extends Bloc<MemberEvent, MemberState> {
  final GetMembersUseCase getMembersUseCase;

  MemberBloc({
    required this.getMembersUseCase,
  }) : super(MemberInitial()) {
    on<LoadMembers>(_onLoadMembers);
    on<RefreshMembers>(_onRefreshMembers);
    on<SearchMembers>(_onSearchMembers);
  }

  Future<void> _onLoadMembers(
    LoadMembers event,
    Emitter<MemberState> emit,
  ) async {
    emit(MemberLoading());

    final params = GetMembersParams(
      page: event.page,
      limit: event.limit,
      searchQuery: event.searchQuery,
      membershipStatus: event.membershipStatus,
    );

    final result = await getMembersUseCase(params);

    result.fold(
      (failure) => emit(MemberError(failure.message)),
      (members) => emit(MemberLoaded(
        members: members,
        hasMore: members.length >= (event.limit ?? 20),
      )),
    );
  }

  Future<void> _onRefreshMembers(
    RefreshMembers event,
    Emitter<MemberState> emit,
  ) async {
    // Emit loading if no current data
    if (state is! MemberLoaded) {
      emit(MemberLoading());
    }

    final params = const GetMembersParams();
    final result = await getMembersUseCase(params);

    result.fold(
      (failure) => emit(MemberError(failure.message)),
      (members) => emit(MemberLoaded(members: members)),
    );
  }

  Future<void> _onSearchMembers(
    SearchMembers event,
    Emitter<MemberState> emit,
  ) async {
    emit(MemberLoading());

    final params = GetMembersParams(searchQuery: event.query);
    final result = await getMembersUseCase(params);

    result.fold(
      (failure) => emit(MemberError(failure.message)),
      (members) => emit(MemberLoaded(members: members)),
    );
  }
}
