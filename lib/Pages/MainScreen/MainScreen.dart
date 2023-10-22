import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:get/get.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:mylos_adoption_app/Handlers/Edit_profile_handler.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_1.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_1_user.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_3.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_4.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_4_Adopter.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../app/modules/market_place_home/controllers/market_place_home_controller.dart';
import '../../app/modules/market_place_home/views/market_place_home_view.dart';
import '../../app/reusable/global_widget.dart';

class TestScreen extends StatefulWidget {
  final bool type;
  int pageIndex;

  TestScreen({required this.type, required this.pageIndex});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  List<RefreshController> _refreshControllers = [
    RefreshController(),
    RefreshController(),
    RefreshController(),
    RefreshController(),
  ];
  List<RefreshController> _refreshControllersForExisting = [
    RefreshController(),
    RefreshController(),
  ];
  FlutterSecureStorage _secu = FlutterSecureStorage();

  Future<void> reloadData() async {
    if (isExisting ? (widget.pageIndex == 0) : (widget.pageIndex == 1)) {
      Get.put<MarketPlaceHomeController>(MarketPlaceHomeController())
          .reloadData();
    }
    isExisting
        ? _refreshControllersForExisting[widget.pageIndex].refreshCompleted()
        : _refreshControllers[widget.pageIndex].refreshCompleted();
  }

  bool isExisting = false;

  @override
  void initState() {
    checkIsExisting();
    super.initState();
  }

  checkIsExisting() async {
    String? typeString = await _secu.read(key: 'isExisting');

    if (typeString == "true") {
      isExisting = true;
      setState(() {});
    } else {
      isExisting = false;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardDismisser(
      child: SafeArea(
        child: Scaffold(
            body: SmartRefresher(
                controller: isExisting
                    ? _refreshControllersForExisting[widget.pageIndex]
                    : _refreshControllers[widget.pageIndex],
                onRefresh: () async => reloadData(),
                header: refreshIndicator(),
                child: _buildScreenContent(widget.pageIndex)),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: widget.pageIndex,
              onTap: (index) {
                widget.pageIndex = index;
                setState(() {});
              },
              showSelectedLabels: false,
              showUnselectedLabels: false,
              type: BottomNavigationBarType.fixed,
              items: isExisting
                  ? [
                      BottomNavigationBarItem(
                          icon: Icon(
                            widget.pageIndex == 0
                                ? Icons.shopping_bag
                                : Icons.shopping_bag_outlined,
                            color: widget.pageIndex == 0
                                ? Color(0xff691A47)
                                : Color(0xff999999),
                            size: 35,
                          ),
                          label: ""),
                      BottomNavigationBarItem(
                          icon: Icon(
                            widget.pageIndex == 1
                                ? Icons.person
                                : Icons.person_outline,
                            color: widget.pageIndex == 1
                                ? Color(0xff691A47)
                                : Color(0xff999999),
                            size: 35,
                          ),
                          label: ""),
                    ]
                  : [
                      BottomNavigationBarItem(
                          icon: Icon(
                            widget.pageIndex == 0
                                ? Icons.home_rounded
                                : Icons.home_outlined,
                            color: widget.pageIndex == 0
                                ? Color(0xff691A47)
                                : Color(0xff999999),
                            size: 35,
                          ),
                          label: ""),
                      BottomNavigationBarItem(
                          icon: Icon(
                            widget.pageIndex == 1
                                ? Icons.shopping_bag
                                : Icons.shopping_bag_outlined,
                            color: widget.pageIndex == 1
                                ? Color(0xff691A47)
                                : Color(0xff999999),
                            size: 35,
                          ),
                          label: ""),
                      BottomNavigationBarItem(
                          icon: Icon(
                            widget.pageIndex == 2
                                ? CupertinoIcons.chat_bubble_fill
                                : CupertinoIcons.chat_bubble,
                            color: widget.pageIndex == 2
                                ? Color(0xff691A47)
                                : Color(0xff999999),
                            size: 35,
                          ),
                          label: ""),
                      BottomNavigationBarItem(
                          icon: Icon(
                            widget.pageIndex == 3
                                ? Icons.person
                                : Icons.person_outline,
                            color: widget.pageIndex == 3
                                ? Color(0xff691A47)
                                : Color(0xff999999),
                            size: 35,
                          ),
                          label: ""),
                    ],
            )),
      ),
    );
  }

  Widget _buildScreenContent(_currentIndex) {
    if (isExisting) {
      switch (_currentIndex) {
        case 0:
          return MarketPlaceHomeView();
        case 1:
          return Page4();
        default:
          return Container();
      }
    } else {
      switch (_currentIndex) {
        case 0:
          return widget.type ? Page1Owner() : Page1();
        case 1:
          return MarketPlaceHomeView();
        case 2:
          return Chatscreen(widget.type);
        case 3:
          if (Get.isRegistered<EditProfile>() && (widget.type == false)) {
            Get.delete<EditProfile>();
          }
          return widget.type ? Page4Adopter() : Page4();
        default:
          return Container();
      }
    }
  }
}
