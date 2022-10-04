import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class ImagePage extends StatefulWidget {
  PageController controller;
  ImagePage({required this.controller});
  @override
  State<ImagePage> createState() => _ImagePageState();
}


class _ImagePageState extends State<ImagePage> {
  TextEditingController descController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  bool isLength = false;
  late String image;
  bool isC1 = false;
  String image1 = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: Column(
        children: [
          Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (105/844),
                left: (20/390) * MediaQuery.of(context).size.width ,
                child: IconButton(
                    onPressed: () {
                      widget.controller.previousPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.easeIn,
                      );
                    },
                    icon: Icon(Icons.arrow_back)),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (165/844),
                left: (45/390) * MediaQuery.of(context).size.width ,
                child: Text('Upload Images',style: TextStyle(
                    color: Color(0xff333333),
                    fontSize: 40,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600
                ),),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (220/844),
                left: (45/390) * MediaQuery.of(context).size.width ,
                child: Text('* 3 mandatory',style: TextStyle(
                    color: Color(0xffB3B3B3),
                    fontSize: 12,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400
                ),),
              ),
               Positioned(
                top:MediaQuery.of(context).size.height * (288/844),
                left: (95/390) * MediaQuery.of(context).size.width ,
                child: GestureDetector(
                  onTap: ()async {
                    final XFile? photo = await _picker.pickImage(source: ImageSource.gallery);
                    image = photo!.path;
                    final String path = (await getApplicationDocumentsDirectory()).path;
                    final  fileName = (image.split('/').last);
                    await photo.saveTo('$path/$fileName');
                    
                    setState(() {
                      isC1 = true;
                      image1 = '$path/$fileName';
                      print(image1);
                    });
                  },
                  child: Container(
                    height: MediaQuery.of(context).size.height*(200/844),
                    width: MediaQuery.of(context).size.width*(200/390),
                    decoration: BoxDecoration(
                      color: Color(0xffE6E6E6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: isC1?Image.file(File('$image1')):Image(
                        image: AssetImage("images/image_page.png"),
                        width: (25/390) * MediaQuery.of(context).size.width,
                      ),
                    ),
                  ),
                )
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (528/844),
                left: (25/390) * MediaQuery.of(context).size.width ,
                child: Container(
                  height: MediaQuery.of(context).size.height*(100/844),
                  width: MediaQuery.of(context).size.width*(100/390),
                  decoration: BoxDecoration(
                    color: Color(0xffE6E6E6),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Image(
                      image: AssetImage("images/image_page.png"),
                      width: (12.5/390) * MediaQuery.of(context).size.width,
                    ),
                  ),
                )
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (528/844),
                left: (145/390) * MediaQuery.of(context).size.width ,
                child: Container(
                  height: MediaQuery.of(context).size.height*(100/844),
                  width: MediaQuery.of(context).size.width*(100/390),
                  decoration: BoxDecoration(
                    color: Color(0xffE6E6E6),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Image(
                      image: AssetImage("images/image_page.png"),
                      width: (12.5/390) * MediaQuery.of(context).size.width,
                    ),
                  ),
                )
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (528/844),
                left: (265/390) * MediaQuery.of(context).size.width ,
                child: Container(
                  height: MediaQuery.of(context).size.height*(100/844),
                  width: MediaQuery.of(context).size.width*(100/390),
                  decoration: BoxDecoration(
                    color: Color(0xffE6E6E6),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Image(
                      image: AssetImage("images/image_page.png"),
                      width: (12.5/390) * MediaQuery.of(context).size.width,
                    ),
                  ),
                )
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (678/844),
                left: (65/390) * MediaQuery.of(context).size.width ,
                child: SizedBox(
                  height: MediaQuery.of(context).size.height*(50/844),
                  width: MediaQuery.of(context).size.width*(260/390),
                  child: ElevatedButton(
                    onPressed: () {
                      widget.controller.nextPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.easeIn,
                      );
                    },
                    child: Text('Next',style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w300
                    ),),
                    style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all<Color>(Color(0xff691A47)),
                        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6.0)
                            )
                        )
                    ),
                  ),
                ),

              ),
            ],
          ),
        ],
      ),
    );
  }
}
