import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart';
import 'package:mylos_adoption_app/Models/animal_profile.dart';

part 'animal_profile_event.dart';
part 'animal_profile_state.dart';

class AnimalProfileBloc extends Bloc<AnimalProfileEvent, AnimalProfileState> {
  AnimalProfileBloc() : super(AnimalProfilesInitial()) {

    on<LoadAnimalProfile>((event, emit) async {
      try {
        emit(AnimalProfilesLoading());

        Response response = await get(
          Uri.parse("http://35.154.38.236:1337/api/pet/"),
          headers: {
            "Authorization": "token 604da54e972efcfc263e7334f67a2bc122d308a8"
          }
        );
        var responseData = jsonDecode(response.body); 
        List<dynamic> _animalProfiles = []; //TODO: Tell to remove the garbage data from the db
        for(int i = 0; i < responseData['results'].length; i++) {
          if(responseData['results'][i]['video'] != null) {
            _animalProfiles.add(responseData['results'][i]);
          }
        }       

        
        emit(AnimalProfilesLoaded(animalProfiles: _animalProfiles));
      } catch(e) {
        emit(AnimalProfilesError(e.toString()));
      }
    });


    // on<AddAnimalProfile>((event, emit) {

    // });
    // on<RemoveAnimalProfile>(_onRemoveSwipeCards);
  }
}
