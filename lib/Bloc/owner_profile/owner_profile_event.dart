part of 'owner_profile_bloc.dart';

abstract class OwnerProfileEvent extends Equatable {
  const OwnerProfileEvent();

  @override
  List<dynamic> get props => [];
}

class LoadOwnerProfile extends OwnerProfileEvent {
  final List<dynamic> ownerProfiles;

  LoadOwnerProfile({this.ownerProfiles = const <dynamic>[]});

  @override
  List<dynamic> get props => [ownerProfiles];
}

class AddOwnerProfile extends OwnerProfileEvent {
  final List<OwnerProfile> ownerProfiles;

  AddOwnerProfile({this.ownerProfiles = const <OwnerProfile>[]});

  @override
  List<Object> get props => [ownerProfiles];
}

class RemoveAnimalProfile extends OwnerProfileEvent {
  final List<OwnerProfile> animalProfiles;

  RemoveAnimalProfile({this.animalProfiles = const <OwnerProfile>[]});

  @override
  List<Object> get props => [animalProfiles];
}
