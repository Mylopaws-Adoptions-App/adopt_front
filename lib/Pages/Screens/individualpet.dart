import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../Handlers/edit_pet_handler.dart';
import '../../app/app_theme/colors.dart';
import '../../app/reusable/global_widget.dart';
import '../../const.dart';

class PetData {
  String? Question;
  String? answer;
  void Function()? onTap;

  PetData({this.Question, this.answer, this.onTap});
}

class IndiPetDetails extends StatefulWidget {
  IndiPetDetails();

  @override
  State<IndiPetDetails> createState() => _IndiPetDetailsState();
}

class _IndiPetDetailsState extends State<IndiPetDetails> {
  EditPetController editPetController = Get.put(EditPetController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder(builder: (EditPetController editPetController) {
      if (editPetController.isLoading) {
        return Center(
          child: CircularProgressIndicator(
            color: AppColors.purple,
          ),
        );
      } else {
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
                    "Edit Pet",
                    style: TextStyle(
                        color: Colors.black,
                        fontFamily: "Inter",
                        fontSize: 20,
                        fontWeight: FontWeight.w500),
                  ),
                  centerTitle: true,
                ),
                body: SmartRefresher(
                  controller: Constants.refreshController,
                  onRefresh: () async {
                    editPetController.getDetails();
                    Constants.refreshController.refreshCompleted();
                  },
                  header: refreshIndicator(),
                  child: SingleChildScrollView(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20.0, vertical: 5),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Mark Pet as Adopted',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16),
                                ),
                                InkWell(
                                  onTap: () {
                                    editPetController.showMyDialog(context);
                                  },
                                  child: SizedBox(
                                      width: 30,
                                      child:
                                          Image.asset('images/final_paw.png')),
                                )
                              ],
                            ),
                            ListView.builder(
                                itemCount: editPetController.petList.length,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (context, i) {
                                  return InkWell(
                                    onTap: editPetController.petList[i].onTap,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 7),
                                      child: Container(
                                          height: 50,
                                          width:
                                              MediaQuery.of(context).size.width,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(40),
                                            ),
                                            border: Border.all(
                                              width: 1,
                                              color: Colors.grey,
                                              style: BorderStyle.solid,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 15),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    editPetController.petList[i]
                                                            .Question ??
                                                        '',
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                        fontSize: 11,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color:
                                                            Color(0xff691A47)),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )),
                                    ),
                                  );
                                })
                          ],
                        )),
                  ),
                )),
          ),
        );
      }
    });
  }
}
