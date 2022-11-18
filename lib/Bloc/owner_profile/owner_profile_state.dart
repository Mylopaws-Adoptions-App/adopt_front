part of 'owner_profile_bloc.dart';

abstract class OwnerProfileState extends Equatable {
  const OwnerProfileState();

  @override
  List<dynamic> get props => [];
}

class OwnerProfilesInitial extends OwnerProfileState {}

class OwnerProfilesLoading extends OwnerProfileState {}

class OwnerProfilesLoaded extends OwnerProfileState {
  // final List<AnimalProfile> animalProfiles;
  final List<dynamic> ownerProfiles;

  OwnerProfilesLoaded({this.ownerProfiles = const <dynamic>[]});

  @override
  List<dynamic> get props => [ownerProfiles];
}

class OwnerProfilesError extends OwnerProfileState {
  final String? message;
  const OwnerProfilesError(this.message);
}
