part of 'animal_profile_bloc.dart';

abstract class AnimalProfileState extends Equatable {
  const AnimalProfileState();
  
  @override
  List<Object> get props => [];
}

class AnimalProfilesLoading extends AnimalProfileState {}

class AnimalProfilesLoaded extends AnimalProfileState {
  final List<AnimalProfile> animalProfiles;

  AnimalProfilesLoaded({this.animalProfiles = const <AnimalProfile>[]});

  @override
  List<Object> get props => [animalProfiles];
}
