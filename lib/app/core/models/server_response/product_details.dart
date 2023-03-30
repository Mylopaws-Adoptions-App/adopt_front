// To parse this JSON data, do
//
//     final productDetails = productDetailsFromJson(jsonString);

import 'dart:convert';

ProductDetails productDetailsFromJson(String str) =>
    ProductDetails.fromJson(json.decode(str));

String productDetailsToJson(ProductDetails data) => json.encode(data.toJson());

class ProductDetails {
  ProductDetails({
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

  dynamic id;
  List<String>? productImages;
  String? categoryName;
  String? brandName;
  String? weightUnitName;
  String? productType;
  String? name;
  String? description;
  String? price;
  dynamic quantity;
  dynamic weight;
  String? staticId;
  String? productImg;
  bool? isDeleted;
  dynamic category;
  dynamic weightUnit;
  dynamic brand;
  dynamic seller;

  factory ProductDetails.fromJson(Map<String, dynamic> json) => ProductDetails(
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
        weight: json["weight"],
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
