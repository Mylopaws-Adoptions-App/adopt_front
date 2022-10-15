part of 'animal_profile_bloc.dart';

abstract class AnimalProfileEvent extends Equatable {
  const AnimalProfileEvent();

  @override
  List<Object> get props => [];
}

class LoadAnimalProfile extends AnimalProfileEvent {
  final List<AnimalProfile> animalProfiles;

  LoadAnimalProfile({this.animalProfiles = const <AnimalProfile>[]});

  @override
  List<Object> get props => [animalProfiles];
}

class AddAnimalProfile extends AnimalProfileEvent {
  final List<AnimalProfile> animalProfiles;

  AddAnimalProfile({this.animalProfiles = const <AnimalProfile>[]});

  @override
  List<Object> get props => [animalProfiles];
}

class RemoveAnimalProfile extends AnimalProfileEvent {
  final List<AnimalProfile> animalProfiles;

  RemoveAnimalProfile({this.animalProfiles = const <AnimalProfile>[]});

  @override
  List<Object> get props => [animalProfiles];
}
