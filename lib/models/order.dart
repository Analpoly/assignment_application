import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String id; 
  final String orderId;
  final String customerName;
  final String status;
  final double total;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  OrderModel({
    required this.id,
    required this.orderId,
    required this.customerName,
    required this.status,
    required this.total,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'customerName': customerName,
      'status': status,
      'total': total,
      'notes': notes,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  factory OrderModel.fromSnapshot(DocumentSnapshot snap) {
    final data = snap.data() as Map<String, dynamic>;
    return OrderModel(
      id: snap.id,
      orderId: data['orderId'] ?? '',
      customerName: data['customerName'] ?? '',
      status: data['status'] ?? 'pending',
      total: (data['total'] ?? 0).toDouble(),
      notes: data['notes'],
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
