import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/assets.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';
import 'package:mylos_adoption_app/app/core/models/server_response/address_list.dart';
import 'package:mylos_adoption_app/app/reusable/app_button/app_button.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';
import 'package:shimmer/shimmer.dart';

import '../../../app_theme/colors.dart';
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
        body: ListView(
          children: [
            Obx(() {
              if (controller.isLoading.isTrue) {
                return _addressSimmer();
              } else {
                var data = controller.addressList.value.results;
                return ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: data?.length,
                    itemBuilder: (context, i) {
                      return _addressList(data, i);
                    });
              }
            }),
            Padding(
              padding: EdgeInsets.only(
                  top: Get.height * 0.02, bottom: Get.height * 0.02),
              child: Align(
                alignment: Alignment.center,
                child: AppButton(
                  "ADD NEW ADDRESS",
                  onPressed: () {},
                  padding: EdgeInsets.symmetric(
                      vertical: Get.height * 0.02,
                      horizontal: Get.width * 0.22),
                ),
              ),
            )
          ],
        ));
  }

  ListView _addressSimmer() {
    return ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: 3,
        itemBuilder: (context, i) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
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

  Widget _addressList(List<Result>? data, int i) {
    return Obx(
      () => GestureDetector(
          onTap: () {
            for (int i = 0; i < data!.length; i++) {
              controller.addressArgument[i].isSelected = false;
            }
            controller.addressArgument[i].isSelected = true;

            Get.find<SubCategoryController>().address.value =
                controller.addressArgument[i].selectedAddress ?? "";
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
                      AssetsString.home,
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
                            "Home",
                            style: inter.get16.w500.black,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: Get.height * 0.005),
                            child: AppText(
                              "${data?[i].houseNo ?? ""}, ${data?[i].address1 ?? ""}, ${data?[i].city ?? ""}, ${data?[i].state ?? ""}, ${data?[i].country ?? ""}, (${data?[i].zipCode ?? ""}). ",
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
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              AppTextButton(
                                "EDIT",
                                onPressed: () {},
                              ),
                              AppTextButton(
                                "DELETE",
                                onPressed: () {},
                              )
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
