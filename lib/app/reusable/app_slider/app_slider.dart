import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app_theme/colors.dart';

class AppSlider extends StatelessWidget {
  final int itemCount;
  final List<Widget>? items;

  final Function(int, CarouselPageChangedReason) onPageChanged;
  final double? carouselHeight;
  final bool padEnds;
  final bool enableInfiniteScroll;
  final int currentIndex;
  final double? viewportFraction;
  final double? aspectRatio;
  final double? enlargeFactor;
  final bool autoPlay;
  final bool disableCenter;
  final bool enlargeCenterPage;
  final bool reverse;
  final bool animateToClosest;
  final Axis? scrollDirection;
  final ScrollPhysics? scrollPhysics;
  final Duration? autoPlayAnimationDuration;

  const AppSlider({
    Key? key,
    required this.itemCount,
    required this.items,
    required this.onPageChanged,
    this.carouselHeight,
    this.padEnds = true,
    this.enableInfiniteScroll = true,
    this.animateToClosest = true,
    required this.currentIndex,
    this.viewportFraction,
    this.aspectRatio,
    this.enlargeFactor,
    this.autoPlayAnimationDuration,
    this.autoPlay = false,
    this.reverse = false,
    this.scrollPhysics,
    this.disableCenter = false,
    this.enlargeCenterPage = false,
    this.scrollDirection,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
            options: CarouselOptions(
                height: carouselHeight ?? 150.0,
                enlargeCenterPage: true,
                autoPlay: false,
                aspectRatio: aspectRatio ?? 2.75 / 1,
                autoPlayCurve: Curves.fastOutSlowIn,
                enableInfiniteScroll: true,
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                viewportFraction: viewportFraction ?? 0.9,
                onPageChanged: onPageChanged),
            items: items),
        Padding(
          padding: EdgeInsets.symmetric(vertical: Get.height * 0.02),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(itemCount, (index) {
              return currentIndex == index
                  ? Container(
                      width: 28,
                      height: 14.0 + 2,
                      decoration: BoxDecoration(
                          color: AppColors.purple,
                          borderRadius: BorderRadius.circular(10)),
                      child: Center(
                        child: Text(
                          "${currentIndex + 1}/${itemCount}",
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 8,
                              color: Colors.white),
                        ),
                      ),
                    )
                  : Container(
                      width: 14.0,
                      height: 14.0,
                      margin: EdgeInsets.symmetric(horizontal: 14.0 / 2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.smokeGray,
                      ),
                    );
            }),
          ),
        )
      ],
    );
  }
}
