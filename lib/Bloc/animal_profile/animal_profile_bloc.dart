import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart';
import 'package:mylos_adoption_app/Models/animal_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../const.dart';

part 'animal_profile_event.dart';
part 'animal_profile_state.dart';

class AnimalProfileBloc extends Bloc<AnimalProfileEvent, AnimalProfileState> {
  AnimalProfileBloc() : super(AnimalProfilesInitial()) {
    on<LoadAnimalProfile>((event, emit) async {
      try {
        emit(AnimalProfilesLoading());
        SharedPreferences storage = await SharedPreferences.getInstance();
        var token = await storage.getString('token');

        print('in animal bloc');
        print(token);

        Response response = await get(
            Uri.parse("${Constants.baseUrl}/api/pet/"),
            headers: {"Authorization": "token $token"});
        var responseData = jsonDecode(response.body);
        print('response data');
        print(responseData);
        List<dynamic> _animalProfiles =
            []; //TODO: Tell to remove the garbage data from the db
        for (int i = 0; i < responseData['results'].length; i++) {
          _animalProfiles.add(responseData['results'][i]);
        }

        emit(AnimalProfilesLoaded(animalProfiles: _animalProfiles));
      } catch (e) {
        emit(AnimalProfilesError(e.toString()));
      }
    });

    // on<AddAnimalProfile>((event, emit) {

    // });
    // on<RemoveAnimalProfile>(_onRemoveSwipeCards);
  }
}
