// To parse this JSON data, do
//
//     final checkOut = checkOutFromJson(jsonString);

import 'dart:convert';

CheckOut checkOutFromJson(String str) => CheckOut.fromJson(json.decode(str));

String checkOutToJson(CheckOut data) => json.encode(data.toJson());

class CheckOut {
  CheckOut({
    required this.mrpTotal,
    required this.discountCouponAmount,
    required this.patymOrderUid,
    required this.deliveryCost,
    required this.payableAmount,
    required this.order,
  });

  double mrpTotal;
  double discountCouponAmount;
  String patymOrderUid;
  double deliveryCost;
  double payableAmount;
  List<Order> order;

  factory CheckOut.fromJson(Map<String, dynamic> json) => CheckOut(
    mrpTotal: json["mrp_total"] ?? 0.0,
    discountCouponAmount: json["discount_coupon_amount"] ?? 0.0,
    patymOrderUid: json["patym_order_uid"],
    deliveryCost: json["delivery_cost"] ?? 0.0,
    payableAmount: json["payable_amount"] ?? 0.0,
    order: List<Order>.from(json["order"].map((x) => Order.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "mrp_total": mrpTotal,
    "discount_coupon_amount": discountCouponAmount,
    "patym_order_uid": patymOrderUid,
    "delivery_cost": deliveryCost,
    "payable_amount": payableAmount,
    "order": List<dynamic>.from(order.map((x) => x.toJson())),
  };
}

class Order {
  Order({
    required this.id,
    required this.orderDetails,
    required this.shippingAddress,
    required this.orderId,
    required this.patymOrderUid,
    required this.mrpTotal,
    required this.deliveryCost,
    required this.discountCouponAmount,
    required this.payableAmount,
    required this.orderStatus,
    required this.orderedDate,
    required this.paymentStatus,
    required this.user,
    required this.coupon,
  });

  int id;
  List<OrderDetail> orderDetails;
  ShippingAddress shippingAddress;
  String orderId;
  String patymOrderUid;
  String mrpTotal;
  String deliveryCost;
  String discountCouponAmount;
  String payableAmount;
  String orderStatus;
  DateTime orderedDate;
  String paymentStatus;
  int user;
  int coupon;

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json["id"] ?? 0,
    orderDetails: List<OrderDetail>.from(json["order_details"].map((x) => OrderDetail.fromJson(x))),
    shippingAddress: ShippingAddress.fromJson(json["shipping_address"]),
    orderId: json["order_id"],
    patymOrderUid: json["patym_order_uid"],
    mrpTotal: json["mrp_total"],
    deliveryCost: json["delivery_cost"],
    discountCouponAmount: json["discount_coupon_amount"],
    payableAmount: json["payable_amount"],
    orderStatus: json["order_status"],
    orderedDate: DateTime.parse(json["ordered_date"]),
    paymentStatus: json["payment_status"],
    user: json["user"] ?? 0,
    coupon: json["coupon"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_details": List<dynamic>.from(orderDetails.map((x) => x.toJson())),
    "shipping_address": shippingAddress.toJson(),
    "order_id": orderId,
    "patym_order_uid": patymOrderUid,
    "mrp_total": mrpTotal,
    "delivery_cost": deliveryCost,
    "discount_coupon_amount": discountCouponAmount,
    "payable_amount": payableAmount,
    "order_status": orderStatus,
    "ordered_date": orderedDate.toIso8601String(),
    "payment_status": paymentStatus,
    "user": user,
    "coupon": coupon,
  };
}

class OrderDetail {
  OrderDetail({
    required this.id,
    required this.user,
    required this.product,
    required this.productPrice,
    required this.quantity,
    required this.orderAmount,
    required this.createdAt,
    required this.updatedAt,
    required this.order,
    required this.seller,
  });

  int id;
  String user;
  Product product;
  String productPrice;
  int quantity;
  String orderAmount;
  DateTime createdAt;
  DateTime updatedAt;
  int order;
  int seller;

  factory OrderDetail.fromJson(Map<String, dynamic> json) => OrderDetail(
    id: json["id"] ?? 0,
    user: json["user"],
    product: Product.fromJson(json["product"]),
    productPrice: json["product_price"],
    quantity: json["quantity"],
    orderAmount: json["order_amount"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    order: json["order"] ?? 0,
    seller: json["seller"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user": user,
    "product": product.toJson(),
    "product_price": productPrice,
    "quantity": quantity,
    "order_amount": orderAmount,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "order": order,
    "seller": seller,
  };
}

class Product {
  Product({
    required this.id,
    required this.productImages,
    required this.categoryName,
    required this.brandName,
    required this.weightUnitName,
    required this.productType,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.weight,
    required this.staticId,
    required this.productImg,
    required this.isDeleted,
    required this.category,
    required this.weightUnit,
    required this.brand,
    required this.seller,
  });

  int id;
  List<String> productImages;
  String categoryName;
  String brandName;
  String weightUnitName;
  String productType;
  String name;
  String description;
  String price;
  int quantity;
  double weight;
  String staticId;
  String productImg;
  bool isDeleted;
  int category;
  int weightUnit;
  int brand;
  int seller;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"] ?? 0,
    productImages: List<String>.from(json["product_images"].map((x) => x)),
    categoryName: json["category_name"],
    brandName: json["brand_name"],
    weightUnitName: json["weight_unit_name"],
    productType: json["product_type"],
    name: json["name"],
    description: json["description"],
    price: json["price"],
    quantity: json["quantity"] ?? 0,
    weight: json["weight"],
    staticId: json["static_id"],
    productImg: json["product_img"],
    isDeleted: json["is_deleted"],
    category: json["category"] ?? 0,
    weightUnit: json["weight_unit"] ?? 0,
    brand: json["brand"] ?? 0,
    seller: json["seller"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "product_images": List<dynamic>.from(productImages.map((x) => x)),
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

class ShippingAddress {
  ShippingAddress({
    required this.id,
    required this.fullname,
    required this.houseNo,
    required this.address1,
    this.address2,
    required this.zipCode,
    required this.mobileNo,
    required this.city,
    required this.state,
    required this.country,
    required this.addressType,
    required this.order,
    required this.user,
  });

  int id;
  String fullname;
  String houseNo;
  String address1;
  dynamic address2;
  String zipCode;
  String mobileNo;
  String city;
  String state;
  String country;
  String addressType;
  int order;
  int user;

  factory ShippingAddress.fromJson(Map<String, dynamic> json) => ShippingAddress(
    id: json["id"] ?? 0,
    fullname: json["fullname"],
    houseNo: json["house_no"],
    address1: json["address1"],
    address2: json["address2"],
    zipCode: json["zip_code"],
    mobileNo: json["mobile_no"],
    city: json["city"],
    state: json["state"],
    country: json["country"],
    addressType: json["address_type"],
    order: json["order"] ?? 0 ,
    user: json["user"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "fullname": fullname,
    "house_no": houseNo,
    "address1": address1,
    "address2": address2,
    "zip_code": zipCode,
    "mobile_no": mobileNo,
    "city": city,
    "state": state,
    "country": country,
    "address_type": addressType,
    "order": order,
    "user": user,
  };
}
