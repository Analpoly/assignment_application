import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order.dart';
import '../services/firebase_service.dart';

class OrderRepository {
  final FirebaseService _service;

  OrderRepository(this._service);

  Stream<List<OrderModel>> ordersStream() {
    return _service.ordersRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => OrderModel.fromSnapshot(d)).toList());
  }

  Future<List<OrderModel>> fetchAll() async {
    final snap = await _service.ordersRef.orderBy('createdAt', descending: true).get();
    return snap.docs.map((d) => OrderModel.fromSnapshot(d)).toList();
  }

  Future<void> addOrder(OrderModel order) async {
    await _service.ordersRef.add(order.toMap());
  }

  Future<void> updateOrder(String id, Map<String, dynamic> changes) async {
    changes['updatedAt'] = FieldValue.serverTimestamp();
    await _service.ordersRef.doc(id).update(changes);
  }

  Future<void> deleteOrder(String id) async {
    await _service.ordersRef.doc(id).delete();
  }

  Future<List<OrderModel>> filterByStatus(String status) async {
    final snap = await _service.ordersRef.where('status', isEqualTo: status).get();
    return snap.docs.map((d) => OrderModel.fromSnapshot(d)).toList();
  }
}
