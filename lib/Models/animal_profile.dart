import 'package:equatable/equatable.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_1.dart';

enum Animal { DOG, CAT }

class AnimalProfile extends Equatable {
  final String id;
  final String name;
  // final String video;
  final Map<String, dynamic> data;
  final List photos;
  // final Animal animalType;

  AnimalProfile(
      {required this.id,
      required this.name,
      // required this.video,
      required this.data,
      required this.photos
      // required this.description,
      // required this.specialDescription,
      // required this.animalType,
      // this.specialities,
      // this.imageList,
      }) {
    // specialities = specialities ?? [];
    // imageList = imageList ?? [];
  }

  AnimalProfile copyWith(
      {String? id,
      String? name,
      // String? video,
      Map<String, dynamic>? data,
      List? photos
      // String? description,
      // String? specialDescription,
      // Animal? animalType,
      // List<String>? imageList,
      // List<String>? specialities,
      }) {
    return AnimalProfile(
        id: id ?? this.id,
        name: name ?? this.name,
        // video: video ?? this.video,
        data: data ?? this.data,
        photos: photos ?? this.photos
        // description: description ?? this.description,
        // specialDescription: specialDescription ?? this.specialDescription,
        // animalType: animalType ?? this.animalType,
        // imageList: imageList ?? this.imageList,
        // specialities: specialities ?? this.specialities
        );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        // video,
        data
        // description,
        // specialDescription,
        // animalType,
        // imageList,
        // specialities
      ];

  // static List<AnimalProfile> animalProfiles = [
  //   AnimalProfile(
  //     id: "1",
  //     name: "Tommy",
  //     animalType: Animal.DOG,
  //     description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Velit enim morbi imperdiet",
  //     specialDescription: "Anything special the rescuer would like to add",
  //     imageList: [
  //       "images/dog_image.png"
  //     ],
  //     specialities: ["Anything", "Anything", "Anything", "Anything", "Anything",]
  //   ),
  //   AnimalProfile(
  //     id: "2",
  //     name: "Dingo",
  //     animalType: Animal.DOG,
  //     description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Velit enim morbi imperdiet",
  //     specialDescription: "Anything special the rescuer would like to add",
  //     imageList: [
  //       "images/dog_image.png"
  //     ],
  //     specialities: ["Anything", "Anything", "Anything", "Anything", "Anything",]
  //   ),
  //   AnimalProfile(
  //     id: "3",
  //     name: "Sam",
  //     animalType: Animal.DOG,
  //     description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Velit enim morbi imperdiet",
  //     specialDescription: "Anything special the rescuer would like to add",
  //     imageList: [
  //       "images/dog_image.png"
  //     ],
  //     specialities: ["Anything", "Anything", "Anything", "Anything", "Anything",]
  //   ),
  // ];
}
