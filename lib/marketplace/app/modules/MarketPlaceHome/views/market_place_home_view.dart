// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../../../routes/app_pages.dart';
import '../../../../components/app_color.dart';
import '../../../../components/app_icons_path.dart';
import '../../../../components/get_size.dart';
import '../../../../components/searchField.dart';

import '../controllers/market_place_home_controller.dart';

class MarketPlaceHomeView extends GetView<MarketPlaceHomeController> {
  MarketPlaceHomeView({Key? key}) : super(key: key);

  MarketPlaceHomeController controller = MarketPlaceHomeController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: _appBar(context),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: W.w6),
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                SearchField(
                    controller: controller.searchController,
                    lableText: "Search for services and pet essentials"),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: Get.height * 0.02),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: W.w7,
                        mainAxisSpacing: W.w7),
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return _marketPlaceBox(index);
                    },
                  ),
                )
              ],
            ),
          ),
        ));
  }

  InkWell _marketPlaceBox(int index) {
    return InkWell(
      onTap: () {
        index.isEven
            ? Get.toNamed(Routes.FOSTER_DETAILS)
            : Get.toNamed(Routes.PET_FOOD_DETAILS);
      },
      child: Stack(
        children: [
          Container(
            height: H.h20,
            width: W.w40,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    index.isEven
                        ? AppColors.blueGrade2.withOpacity(0.5)
                        : AppColors.redGrade2.withOpacity(0.5),
                    index.isEven ? AppColors.blueGrade1 : AppColors.redGrade1
                  ],
                ),
                borderRadius: BorderRadius.circular(20)),
            child: Center(
                child: Text(
              index.isEven ? "Fosters" : "Pet Food",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500),
            )),
          ),
          Align(
              alignment: Alignment.bottomRight,
              child: SizedBox(height: 100, child: Image.asset(AppIcons.wive)))
        ],
      ),
    );
  }

  PreferredSize _appBar(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(60),
      child: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leadingWidth: 70,
        titleSpacing: 0,
        centerTitle: true,
        title: Text(
          "Marketplace",
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.w500, color: Colors.black),
        ),
      ),
    );
  }
}
