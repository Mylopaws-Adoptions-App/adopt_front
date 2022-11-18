import 'package:equatable/equatable.dart';

// import 'package:mylos_adoption_app/Pages/Screens/Page_1.dart';
class OwnerProfile extends Equatable {
  final String id;
  final String name;
  final Map<String, dynamic> data;
  final List photos;
  // final Animal animalType;

  OwnerProfile(
      {required this.id,
      required this.name,
      required this.photos,
      required this.data
      // required this.description,
      // required this.specialDescription,
      // required this.animalType,
      // this.specialities,
      // this.imageList,
      }) {
    // specialities = specialities ?? [];
    // imageList = imageList ?? [];
  }

  OwnerProfile copyWith(
      {String? id, String? name, Map<String, dynamic>? data, List? photos
      // String? description,
      // String? specialDescription,
      // Animal? animalType,
      // List<String>? imageList,
      // List<String>? specialities,
      }) {
    return OwnerProfile(
        id: id ?? this.id,
        name: name ?? this.name,
        photos: photos ?? this.photos,
        data: data ?? this.data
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
        photos,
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
