import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/order.dart';
import '../../viewmodels/order_viewmodel.dart';

class OrderTile extends StatelessWidget {
  final OrderModel order;
  const OrderTile({required this.order});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<OrderViewModel>(context, listen: false);
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(order.customerName),
        subtitle: Text('ID: ${order.orderId} • ₹${order.total.toStringAsFixed(2)}'),
        trailing: PopupMenuButton<String>(
          onSelected: (s) async {
            if (s == 'delete') {
              await vm.deleteOrder(order.id);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Deleted')));
            } else {
              await vm.updateOrderStatus(order.id, s);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Status updated')));
            }
          },
          itemBuilder: (_) => [
            PopupMenuItem(value: 'processing', child: Text('Processing')),
            PopupMenuItem(value: 'completed', child: Text('Completed')),
            PopupMenuItem(value: 'cancelled', child: Text('Cancelled')),
            PopupMenuDivider(),
            PopupMenuItem(value: 'delete', child: Text('Delete', style: TextStyle(color: Colors.red))),
          ],
        ),
        leading: CircleAvatar(child: Text(order.customerName.isNotEmpty ? order.customerName[0] : '?')),
      ),
    );
  }
}
