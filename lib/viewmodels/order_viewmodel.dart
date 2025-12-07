import 'package:assignment_application/repositories/order_repositories.dart';
import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../models/order.dart';
import 'dart:async';
import 'package:uuid/uuid.dart';

class OrderViewModel extends ChangeNotifier {
  final FirebaseService _service = FirebaseService();
  late final OrderRepository _repo;
  List<OrderModel> orders = [];
  bool isLoading = false;
  String? error;
  StreamSubscription? _ordersSub;

  OrderViewModel() {
    _repo = OrderRepository(_service);
    subscribe();
  }

  void subscribe() {
    isLoading = true;
    notifyListeners();
    _ordersSub?.cancel();
    _ordersSub = _repo.ordersStream().listen((list) {
      orders = list;
      isLoading = false;
      notifyListeners();
    }, onError: (e) {
      error = e.toString();
      isLoading = false;
      notifyListeners();
    });
  }

  Future<void> refreshFromServer() async {
    isLoading = true;
    notifyListeners();
    try {
      final fresh = await _repo.fetchAll();
      orders = fresh;
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addOrder({
    required String customerName,
    required double total,
    String status = 'pending',
    String? notes,
  }) async {
    final now = DateTime.now();
    final model = OrderModel(
      id: '', // will be assigned by Firestore
      orderId: Uuid().v4().substring(0, 8),
      customerName: customerName,
      status: status,
      total: total,
      notes: notes,
      createdAt: now,
      updatedAt: now,
    );
  
    await _repo.addOrder(model);
  }

  Future<void> updateOrderStatus(String id, String newStatus) async {
    await _repo.updateOrder(id, {'status': newStatus});
  }

  Future<void> deleteOrder(String id) async {
    await _repo.deleteOrder(id);
  }

  Future<void> filterByStatus(String status) async {
    isLoading = true;
    notifyListeners();
    try {
      orders = await _repo.filterByStatus(status);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _ordersSub?.cancel();
    super.dispose();
  }
}
