part of 'animal_profile_bloc.dart';

abstract class AnimalProfileState extends Equatable {
  const AnimalProfileState();
  
  @override
  List<dynamic> get props => [];
}

class AnimalProfilesInitial extends AnimalProfileState {}

class AnimalProfilesLoading extends AnimalProfileState {}

class AnimalProfilesLoaded extends AnimalProfileState {
  // final List<AnimalProfile> animalProfiles;
  final List<dynamic> animalProfiles;

  AnimalProfilesLoaded({this.animalProfiles = const <dynamic>[]});

  @override
  List<dynamic> get props => [animalProfiles];
}

class AnimalProfilesError extends AnimalProfileState {
  final String? message;
  const AnimalProfilesError(this.message);
}
