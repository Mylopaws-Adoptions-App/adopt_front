import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mylos_adoption_app/Models/animal_profile.dart';

part 'animal_profile_event.dart';
part 'animal_profile_state.dart';

class AnimalProfileBloc extends Bloc<AnimalProfileEvent, AnimalProfileState> {
  AnimalProfileBloc() : super(AnimalProfilesLoading()) {
    on<LoadAnimalProfile>(_onLoadSwipeCards);
    on<AddAnimalProfile>(_onAddSwipeCards);
    on<RemoveAnimalProfile>(_onRemoveSwipeCards);
  }

  void _onLoadSwipeCards(LoadAnimalProfile event, Emitter<AnimalProfileState> emit) {
    emit(AnimalProfilesLoaded(animalProfiles: event.animalProfiles));
  }

  void _onAddSwipeCards(AddAnimalProfile event, Emitter<AnimalProfileState> emit) {
    
  }

  void _onRemoveSwipeCards(RemoveAnimalProfile event, Emitter<AnimalProfileState> emit) {
    
  }
}
