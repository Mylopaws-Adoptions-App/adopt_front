import 'package:flutter/material.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:mylos_adoption_app/Pages/Screens/individualpet.dart';

class PetDetails extends StatefulWidget {
  List details;
  PetDetails(this.details);
  @override
  State<PetDetails> createState() => _PetDetailsState();
}

class _PetDetailsState extends State<PetDetails> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: KeyboardDismisser(
        child: Scaffold(
            appBar: AppBar(
              leading: const BackButton(
                color: Colors.black,
              ),
              backgroundColor: Colors.white,
              elevation: 0,
              title: Text(
                "Select Pet",
                style: TextStyle(
                    color: Colors.black,
                    fontFamily: "Inter",
                    fontSize: 20,
                    fontWeight: FontWeight.w500),
              ),
              centerTitle: true,
            ),
            body: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 200,
                      childAspectRatio: 1,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20),
                  itemCount: widget.details[0]["rescued_pets"].length,
                  itemBuilder: (BuildContext ctx, index) {
                    return InkWell(
                      onTap: () {
                        if (!widget.details[0]["rescued_pets"][index]
                            ['adopted']) {
                          List deets = [];
                          deets.add(widget.details[0]["rescued_pets"][index]);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => IndiPetDetails(
                                    widget.details[0]["rescued_pets"][index]
                                        ['id'],
                                    deets)),
                          );
                        }
                      },
                      child: Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(20)),
                        child: Stack(children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: ColorFiltered(
                              colorFilter: ColorFilter.mode(
                                Colors.black.withOpacity(widget.details[0]
                                        ["rescued_pets"][index]['adopted']
                                    ? 1
                                    : 0), // 0 = Colored, 1 = Black & White
                                BlendMode.saturation,
                              ),
                              child: Container(
                                height:
                                    MediaQuery.of(context).size.width * 1.57,
                                width: MediaQuery.of(context).size.width,
                                decoration: BoxDecoration(
                                    color: Colors.redAccent,

                                    //TODO: ASK FOR ANIMAL IMAGE IN API
                                    image: DecorationImage(
                                        image: Image.network(widget.details[0]
                                                    ["rescued_pets"][index]
                                                ['photo'][0]['path'])
                                            .image,
                                        fit: BoxFit.cover),
                                    // image: DecorationImage(
                                    //   image: AssetImage(widget.animalProfile.imageList![0]),
                                    //   fit: BoxFit.cover
                                    // ),
                                    borderRadius: BorderRadius.circular(20)),
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.all(24),
                            height: MediaQuery.of(context).size.width * 1.57,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: LinearGradient(
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withOpacity(0.65)
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter)),
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Text(
                                widget.details[0]["rescued_pets"][index]['data']
                                    ['6']['answer'],
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16),
                              ),
                            ),
                          )
                        ]),
                      ),
                    );
                  }),
            )),
      ),
    );
  }
}
