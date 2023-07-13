import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart';
import 'package:mylos_adoption_app/Models/owner_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../const.dart';

part 'owner_profile_event.dart';

part 'owner_profile_state.dart';

class OwnerProfileBloc extends Bloc<OwnerProfileEvent, OwnerProfileState> {
  OwnerProfileBloc() : super(OwnerProfilesInitial()) {
    on<LoadOwnerProfile>((event, emit) async {
      try {
        emit(OwnerProfilesLoading());
        print('in owner bloc');
        SharedPreferences storage = await SharedPreferences.getInstance();
        var token = await storage.getString('token');

        Response response = await get(
            Uri.parse("${Constants.baseUrl}/api/owner/list/"),
            headers: {"Authorization": "token $token"});
        var responseData = jsonDecode(response.body);
        List<dynamic> _ownerProfiles =
            []; //TODO: Tell to remove the garbage data from the db
        for (int i = 0; i < responseData['results'].length; i++) {
          _ownerProfiles.add(responseData['results'][i]);
        }

        emit(OwnerProfilesLoaded(ownerProfiles: _ownerProfiles));
      } catch (e) {
        emit(OwnerProfilesError(e.toString()));
      }
    });

    // on<AddOwnerProfile>((event, emit) {

    // });
    // on<RemoveOwnerProfile>(_onRemoveSwipeCards);
  }
}
