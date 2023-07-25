import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';
import 'package:mylos_adoption_app/app/reusable/global_widget.dart';
import 'package:mylos_adoption_app/app/utils/utils.dart';
import '../../../app_theme/colors.dart';
import '../../../core/models/local/argument_model.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/app_button/app_button.dart';

import '../../../reusable/generated_scaffold.dart';
import '../../../reusable/images/default_image.dart';
import '../controllers/manage_address_controller.dart';

class UpDateAddress extends StatefulWidget {
  final DialogArgument args;

  const UpDateAddress({
    required this.args,
    Key? key,
  }) : super(key: key);

  @override
  State<UpDateAddress> createState() => _UpDateAddressState();
}

class _UpDateAddressState extends State<UpDateAddress> {
  final ManageAddressController controller = Get.find();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {  controller.getAddressData(widget.args.data);});
  }

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Container(
        height: Get.height * 0.95,
        decoration: BoxDecoration(color: AppColors.appWhite, borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 15),
          child: appScaffold(
              appBar: LopawsAppBar(
                appBarType: BarType.normal,
                centerTitle: true,
                titleText: widget.args.title,
              ),
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                child: Form(
                    key: controller.formKey,
                    child: Obx(() {
                      if (controller.getData.isTrue) {
                        return ListView(
                          children: [
                            addressField(
                                hintText: "HOUSE / FLAT /BLACK NO.",
                                controller: controller.houseController,
                                validator: controller.validateInput),
                            addressField(
                                hintText: "APARTMENT / ROAD / AREA",
                                controller: controller.areaController,
                                validator: controller.validateInput),
                            addressField(
                                hintText: "CITY",
                                controller: controller.cityController,
                                validator: controller.validateInput),
                            addressField(
                                hintText: "PINCODE",
                                controller: controller.zipController,
                                validator: controller.validateInput,
                                maxLength: 6,
                                keyboardType: TextInputType.number),
                            addressField(
                                hintText: "STATE",
                                controller: controller.stateController,
                                validator: controller.validateInput),
                            addressField(
                                hintText: "COUTRY",
                                controller: controller.countryController,
                                validator: controller.validateInput),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: AppText(
                                "Save As",
                                style: inter.get16.w500.space02,
                              ),
                            ),
                            SizedBox(
                              height: 40,
                              child: ListView.separated(
                                  itemCount: controller.addressTypeList.length,
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  itemBuilder: (context, i) {
                                    return Obx(() => GestureDetector(
                                          onTap: () {
                                            controller.addressTypeList.forEach((element) => element.isSelected(false));
                                            controller.addressTypeList[i].isSelected(true);

                                            controller.addressType.value = controller.addressTypeList[i].type;
                                            print(controller.addressType.value);
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: controller.addressTypeList[i].isSelected.isTrue
                                                    ? AppColors.purple.withOpacity(0.3)
                                                    : Color(0xffEEEEEE),
                                                borderRadius: BorderRadius.circular(15),
                                                border: Border.all(
                                                    color: controller.addressTypeList[i].isSelected.isTrue
                                                        ? AppColors.purple
                                                        : Color(0xffCCCCCC))),
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                              child: Row(
                                                children: [
                                                  DefaultImage(
                                                    controller.addressTypeList[i].icon,
                                                    height: 20,
                                                    width: 20,
                                                    color: controller.addressTypeList[i].isSelected.isTrue
                                                        ? AppColors.purple
                                                        : AppColors.black,
                                                  ),
                                                  SizedBox(
                                                    width: 10,
                                                  ),
                                                  AppText(
                                                    controller.addressTypeList[i].typeText,
                                                    style: inter.get12.textColor(
                                                        controller.addressTypeList[i].isSelected.isTrue
                                                            ? AppColors.purple
                                                            : AppColors.black),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ));
                                  },
                                  separatorBuilder: (context, i) {
                                    return SizedBox(width: 20);
                                  }),
                            ),
                            Padding(
                                padding: EdgeInsets.symmetric(vertical: Get.height * 0.05),
                                child: Obx(
                                  () => Align(
                                    alignment: Alignment.center,
                                    child: AppButton(
                                      "SAVE LOCATION",
                                      child: controller.isAddress.isFalse
                                          ? AppText("SAVE LOCATION", style: inter.get16.w500.white)
                                          : Center(
                                              child: CircularProgressIndicator(
                                                color: AppColors.white,
                                              ),
                                            ),
                                      onPressed: () {
                                        if (controller.formKey.currentState!.validate()) {
                                          if (controller.addressType == 0) {
                                            warningSnack("Please Select address type");
                                          } else {
                                            controller.manageAddress(widget.args.isUpdate).then((value) {
                                              controller.cleanData;
                                              Get.find<ManageAddressController>().addressListUrl.value = "";
                                              Get.find<ManageAddressController>().getAddressList.clear();
                                              Get.find<ManageAddressController>()
                                                  .getAddsList(isMore: false)
                                                  .then((value) => Get.back());
                                            });
                                          }
                                        }
                                      },
                                      padding: EdgeInsets.symmetric(
                                          vertical: Get.height * 0.02, horizontal: Get.width * 0.25),
                                    ),
                                  ),
                                ))
                          ],
                        );
                      } else {
                        return CircularProgressIndicator(
                          color: AppColors.purple,
                        );
                      }
                    })),
              )),
        ),
      ),
    );
  }
}

addressField(
    {String? hintText,
    TextEditingController? controller,
    String? Function(String?)? validator,
    int? maxLength,
    TextInputType? keyboardType}) {
  return TextFormField(
    controller: controller,
    validator: validator,
    maxLength: maxLength,
    style: inter.get15.w500.purple,
    cursorColor: AppColors.purple,
    keyboardType: keyboardType,
    decoration: InputDecoration(
      counterText: "",
      hintText: hintText,
      hintStyle: inter.get12.w500,
      enabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: AppColors.appGrey),
      ),
      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: AppColors.purple, width: 2),
      ),
    ),
  );
}
