import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/category_detail_page_controller.dart';

class CategoryDetailPageView extends GetView<CategoryDetailPageController> {
  const CategoryDetailPageView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CategoryDetailPageView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'CategoryDetailPageView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
