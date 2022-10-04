import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class VideoPage extends StatefulWidget {
  PageController controller;
  VideoPage({required this.controller});
  @override
  State<VideoPage> createState() => _VideoPageState();
}


class _VideoPageState extends State<VideoPage> {
  final ImagePicker _picker = ImagePicker();
  late String video;
  bool isC1 = false;
  String video1 = '';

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
                child: Text('Upload video',style: TextStyle(
                    color: Color(0xff333333),
                    fontSize: 40,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600
                ),),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (220/844),
                left: (45/390) * MediaQuery.of(context).size.width ,
                child: Text('* 1 mandatory',style: TextStyle(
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
                  onTap: ()async{
                    final XFile? photo = await _picker.pickVideo(source: ImageSource.gallery);
                    video = photo!.path;
                    setState(() {
                      isC1 = true;
                      video1 = '$video';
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
                      child: isC1?Image.file(File('$video1')):Image(
                        image: AssetImage("images/video_page.png"),
                        width: (25/390) * MediaQuery.of(context).size.width,
                      ),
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
