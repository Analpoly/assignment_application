import 'package:assignment_application/views/orders/orderform_screen.dart';
import 'package:assignment_application/views/widgets/odertile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/order_viewmodel.dart';
import '../../viewmodels/auth_viewmodel.dart';


class OrderListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final orderVM = Provider.of<OrderViewModel>(context);
    final authVM = Provider.of<AuthViewModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text('Orders'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (s) {
              if (s == 'refresh') {
                orderVM.refreshFromServer();
              } else if (s == 'logout') {
                authVM.logout();
              } else {
                orderVM.filterByStatus(s);
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'refresh', child: Text('Refresh from server')),
              PopupMenuDivider(),
              PopupMenuItem(value: 'all', child: Text('All')),
              PopupMenuItem(value: 'pending', child: Text('Pending')),
              PopupMenuItem(value: 'processing', child: Text('Processing')),
              PopupMenuItem(value: 'completed', child: Text('Completed')),
              PopupMenuItem(value: 'cancelled', child: Text('Cancelled')),
              PopupMenuDivider(),
              PopupMenuItem(value: 'logout', child: Text('Logout')),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => OrderFormScreen())),
        child: Icon(Icons.add),
      ),
      body: RefreshIndicator(
        onRefresh: () => orderVM.refreshFromServer(),
        child: orderVM.isLoading
            ? Center(child: CircularProgressIndicator())
            : orderVM.orders.isEmpty
                ? ListView(children: [Center(child: Padding(padding: EdgeInsets.all(32), child: Text('No orders')))])
                : ListView.builder(
                    itemCount: orderVM.orders.length,
                    itemBuilder: (ctx, i) {
                      final order = orderVM.orders[i];
                      return OrderTile(order: order);
                    },
                  ),
      ),
    );
  }
}
