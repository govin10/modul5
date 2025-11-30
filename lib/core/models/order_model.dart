import 'cart_item_model.dart';

class OrderModel {
  final String id;
  final List<CartItemModel> items;
  final DateTime orderDate;
  final String status;
  final double totalAmount;
  final String customerName;
  final String customerPhone;
  final String? deliveryAddress;
  final String? paymentMethod;

  OrderModel({
    required this.id,
    required this.items,
    required this.orderDate,
    required this.status,
    required this.totalAmount,
    required this.customerName,
    required this.customerPhone,
    this.deliveryAddress,
    this.paymentMethod,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((item) => item.toJson()).toList(),
      'orderDate': orderDate.toIso8601String(),
      'status': status,
      'totalAmount': totalAmount,
      'customerName': customerName,
      'customerPhone': customerPhone,
      'deliveryAddress': deliveryAddress,
      'paymentMethod': paymentMethod,
    };
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] ?? '',
      items: List<CartItemModel>.from(
          (json['items'] ?? []).map((x) => CartItemModel.fromJson(x))),
      orderDate: DateTime.parse(json['orderDate'] ?? DateTime.now().toIso8601String()),
      status: json['status'] ?? 'pending',
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      customerName: json['customerName'] ?? '',
      customerPhone: json['customerPhone'] ?? '',
      deliveryAddress: json['deliveryAddress'],
      paymentMethod: json['paymentMethod'],
    );
  }
}