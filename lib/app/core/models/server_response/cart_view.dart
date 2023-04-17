// To parse this JSON data, do
//
//     final cartData = cartDataFromJson(jsonString);

import 'dart:convert';

CartData cartDataFromJson(String str) => CartData.fromJson(json.decode(str));

String cartDataToJson(CartData data) => json.encode(data.toJson());

class CartData {
  CartData({
    this.mrpTotal,
    this.deliveryCost,
    this.discountCouponAmount,
    this.payableAmount,
    this.orderItems,
  });

  dynamic mrpTotal;
  dynamic deliveryCost;
  dynamic discountCouponAmount;
  dynamic payableAmount;
  List<OrderItem>? orderItems;

  factory CartData.fromJson(Map<String, dynamic> json) => CartData(
    mrpTotal: json["mrp_total"],
    deliveryCost: json["delivery_cost"],
    discountCouponAmount: json["discount_coupon_amount"],
    payableAmount: json["payable_amount"],
    orderItems: json["order_items"] == null ? [] : List<OrderItem>.from(json["order_items"]!.map((x) => OrderItem.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "mrp_total": mrpTotal,
    "delivery_cost": deliveryCost,
    "discount_coupon_amount": discountCouponAmount,
    "payable_amount": payableAmount,
    "order_items": orderItems == null ? [] : List<dynamic>.from(orderItems!.map((x) => x.toJson())),
  };
}

class OrderItem {
  OrderItem({
    this.id,
    this.user,
    this.product,
    this.productPrice,
    this.quantity,
    this.orderAmount,
    this.createdAt,
    this.updatedAt,
    this.order,
    this.seller,
  });

  dynamic id;
  String? user;
  Product? product;
  String? productPrice;
 dynamic quantity;
  String? orderAmount;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic order;
  dynamic seller;

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
    id: json["id"],
    user: json["user"],
    product: json["product"] == null ? null : Product.fromJson(json["product"]),
    productPrice: json["product_price"],
    quantity: json["quantity"],
    orderAmount: json["order_amount"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    order: json["order"],
    seller: json["seller"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user": user,
    "product": product?.toJson(),
    "product_price": productPrice,
    "quantity": quantity,
    "order_amount": orderAmount,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "order": order,
    "seller": seller,
  };
}

class Product {
  Product({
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

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    productImages: json["product_images"] == null ? [] : List<String>.from(json["product_images"]!.map((x) => x)),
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
    "product_images": productImages == null ? [] : List<dynamic>.from(productImages!.map((x) => x)),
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
