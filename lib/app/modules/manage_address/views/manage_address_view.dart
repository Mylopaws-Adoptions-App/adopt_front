import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/assets.dart';
import 'package:mylos_adoption_app/app/app_theme/string.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/address_list.dart';
import 'package:mylos_adoption_app/app/reusable/app_button/app_button.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';
import 'package:shimmer/shimmer.dart';

import '../../../app_theme/colors.dart';
import '../../../core/models/local/argument_model.dart';
import '../../../reusable/app_bar/app_bar.dart';
import '../../../reusable/generated_scaffold.dart';
import '../../../reusable/global_widget.dart';
import '../../sub_category/controllers/sub_category_controller.dart';
import '../controllers/manage_address_controller.dart';

class ManageAddressView extends GetView<ManageAddressController> {
  const ManageAddressView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return appScaffold(
        appBar: LopawsAppBar(
          appBarType: BarType.normal,
          centerTitle: true,
          titleText: "Manage Address",
        ),
        body: Column(
          children: [
            Expanded(
              child: Obx(() {
                if (controller.isLoading.isTrue) {
                  return _addressSimmer();
                } else {
                  var data = controller.getAddressList;
                  return Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                            controller: controller.scrollController,
                            itemCount: data.length,
                            itemBuilder: (context, i) {
                              return _addressList(context, data, i);
                            }),
                      ),
                      if (controller.isMoreLoading.isTrue)
                        _addressSimmer(count: 1)
                    ],
                  );
                }
              }),
            ),
            Padding(
              padding: EdgeInsets.only(
                  top: Get.height * 0.02, bottom: Get.height * 0.02),
              child: Align(
                alignment: Alignment.center,
                child: AppButton(
                  "ADD NEW ADDRESS",
                  onPressed: () {
                    controller.openBottomSheet(context, false);
                  },
                  padding: EdgeInsets.symmetric(
                      vertical: Get.height * 0.02,
                      horizontal: Get.width * 0.22),
                ),
              ),
            )
          ],
        ));
  }

  ListView _addressSimmer({int? count}) {
    return ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: count ?? 10,
        itemBuilder: (context, i) {
          return Padding(
            padding: EdgeInsets.symmetric(
                vertical: Get.height * 0.015, horizontal: Get.width * 0.04),
            child: Shimmer.fromColors(
              baseColor: Color(0xffE6E6E6),
              highlightColor: AppColors.appGrey.withOpacity(0.5),
              child: Container(
                  height: Get.height * 0.2,
                  decoration: BoxDecoration(
                    color: AppColors.appGrey.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                  )),
            ),
          );
        });
  }

  Widget _addressList(BuildContext context, List<Result>? data, int i) {
    String icon=AssetsString.home;
    String title="Home";

    String addressType="";
    String address="";
    WidgetsBinding.instance.addPostFrameCallback((_) {   switch (data?[i].addressType) {
      case "1":
        icon = AssetsString.home;
        title = "Home";
        break;
      case "2":
        icon = AssetsString.bag;
        title = "Work";
        break;
      case "3":
        icon = AssetsString.bag;
        title = "Other";
        break;
      default:
        icon = AssetsString.home;
        title = "";
    }
     addressType = data?[i].addressType ?? "";
     address =
        "${data?[i].houseNo ?? ""}, ${data?[i].address1 ?? ""}, ${data?[i].city ?? ""}, ${data?[i].state ?? ""}, ${data?[i].country ?? ""}, (${data?[i].zipCode ?? ""}). ";


    });


    return Obx(
      () => GestureDetector(
          onTap: () {
            for (int i = 0; i < data!.length; i++) {
              controller.addressArgument[i].isSelected = false;
            }
            controller.addressArgument[i].isSelected = true;

            Get.find<SubCategoryController>().addressType.value = addressType ?? "";
            Get.find<SubCategoryController>().address.value = address ?? "";
            Get.find<SubCategoryController>().addressID.value = data[i].id ?? 0;
            Get.back();
          },
          child: Padding(
            padding: EdgeInsets.symmetric(
                vertical: Get.height * 0.015, horizontal: Get.width * 0.04),
            child: Container(
              padding: EdgeInsets.only(
                  top: Get.height * 0.02,
                  right: Get.height * 0.02,
                  left: Get.height * 0.02,
                  bottom: Get.height * 0.01),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: controller.addressArgument[i].isSelected == true
                    ? Border.all(color: AppColors.purple)
                    : Border(),
                boxShadow: controller.addressArgument[i].isSelected == true
                    ? []
                    : [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.25),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 3), // changes position of shadow
                        ),
                      ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: DefaultImage(
                      icon,
                      height: 20,
                      width: 20,
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: Get.width * 0.03),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            title,
                            style: inter.get16.w500.black,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: Get.height * 0.005),
                            child: AppText(
                              address,
                              textAlign: TextAlign.start,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: inter.get12.w400.black,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: Get.height * 0.005),
                            child: AppText(
                              "Phone number : ${data?[i].mobileNo ?? ""}",
                              style: inter.get12.w400.black,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              AppTextButton(
                                "EDIT",
                                onPressed: () {
                                  controller.openBottomSheet(context, true,
                                      data: UpdateAddressArgument(
                                        id:data?[i].id.toString() ?? emptyString,
                                          fullName: data?[i].fullname ?? emptyString,
                                          houseNo: data?[i].houseNo ?? emptyString,
                                          address1: data?[i].address1 ?? emptyString,
                                          zipCode: data?[i].zipCode ?? emptyString,
                                          mobileNo: data?[i].mobileNo ?? emptyString,
                                          city: data?[i].city ?? emptyString,
                                          state: data?[i].state ?? emptyString,
                                          country: data?[i].country ?? emptyString,
                                          addressType:
                                              data?[i].addressType ?? emptyString));

                                },

                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          )),
    );
  }
}
