// models/order_model.dart
class Order {
  final String id;
  final String retailerId;
  final String farmerId;
  final String productId;
  final double quantity;
  final double totalPrice;
  final DateTime orderDate;
  final String status; // pending, confirmed, shipped, delivered, cancelled
  final String deliveryAddress;
  final String? agentId;
  final DateTime? expectedDeliveryDate;

  Order({
    required this.id,
    required this.retailerId,
    required this.farmerId,
    required this.productId,
    required this.quantity,
    required this.totalPrice,
    required this.orderDate,
    this.status = 'pending',
    required this.deliveryAddress,
    this.agentId,
    this.expectedDeliveryDate,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      retailerId: json['retailerId'],
      farmerId: json['farmerId'],
      productId: json['productId'],
      quantity: json['quantity'].toDouble(),
      totalPrice: json['totalPrice'].toDouble(),
      orderDate: DateTime.parse(json['orderDate']),
      status: json['status'],
      deliveryAddress: json['deliveryAddress'],
      agentId: json['agentId'],
      expectedDeliveryDate: json['expectedDeliveryDate'] != null
          ? DateTime.parse(json['expectedDeliveryDate'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'retailerId': retailerId,
      'farmerId': farmerId,
      'productId': productId,
      'quantity': quantity,
      'totalPrice': totalPrice,
      'orderDate': orderDate.toIso8601String(),
      'status': status,
      'deliveryAddress': deliveryAddress,
      'agentId': agentId,
      'expectedDeliveryDate': expectedDeliveryDate?.toIso8601String(),
    };
  }
}