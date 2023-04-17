// To parse this JSON data, do
//
//     final productList = productListFromJson(jsonString);

import 'dart:convert';

ProductList productListFromJson(String str) =>
    ProductList.fromJson(json.decode(str));

String productListToJson(ProductList data) => json.encode(data.toJson());

class ProductList {
  ProductList({
    this.count,
    this.next,
    this.previous,
    this.results,
  });

  int? count;
  dynamic next;
  dynamic previous;
  List<Result>? results;

  factory ProductList.fromJson(Map<String, dynamic> json) => ProductList(
        count: json["count"],
        next: json["next"],
        previous: json["previous"],
        results: json["results"] == null
            ? []
            : List<Result>.from(
                json["results"]!.map((x) => Result.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "count": count,
        "next": next,
        "previous": previous,
        "results": results == null
            ? []
            : List<dynamic>.from(results!.map((x) => x.toJson())),
      };
}

class Result {
  Result({

    this.id,
    this.productImages,
    this.categoryName,
    this.brandName,
    this.weightUnitName,
    this.productType,
    this.name,
    this.description,
    this.price,
    this.quantity,
    this.weight,
    this.staticId,
    this.productImg,
    this.isDeleted,
    this.category,
    this.weightUnit,
    this.brand,
    this.seller,
  });


  int? id;
  List<String>? productImages;
  String? categoryName;
  String? brandName;
  String? weightUnitName;
  String? productType;
  String? name;
  String? description;
  String? price;
  int? quantity;
  double? weight;
  String? staticId;
  String? productImg;
  bool? isDeleted;
  int? category;
  int? weightUnit;
  int? brand;
  int? seller;

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        productImages: json["product_images"] == null
            ? []
            : List<String>.from(json["product_images"]!.map((x) => x)),
        categoryName: json["category_name"],
        brandName: json["brand_name"],
        weightUnitName: json["weight_unit_name"],
        productType: json["product_type"],
        name: json["name"],
        description: json["description"],
        price: json["price"],
        quantity: json["quantity"],
        weight: json["weight"]?.toDouble(),
        staticId: json["static_id"],
        productImg: json["product_img"],
        isDeleted: json["is_deleted"],
        category: json["category"],
        weightUnit: json["weight_unit"],
        brand: json["brand"],
        seller: json["seller"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_images": productImages == null
            ? []
            : List<dynamic>.from(productImages!.map((x) => x)),
        "category_name": categoryName,
        "brand_name": brandName,
        "weight_unit_name": weightUnitName,
        "product_type": productType,
        "name": name,
        "description": description,
        "price": price,
        "quantity": quantity,
        "weight": weight,
        "static_id": staticId,
        "product_img": productImg,
        "is_deleted": isDeleted,
        "category": category,
        "weight_unit": weightUnit,
        "brand": brand,
        "seller": seller,
      };
}
