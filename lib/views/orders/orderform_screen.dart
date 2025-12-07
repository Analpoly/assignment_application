import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/order_viewmodel.dart';

class OrderFormScreen extends StatefulWidget {
  @override
  State<OrderFormScreen> createState() => _OrderFormScreenState();
}

class _OrderFormScreenState extends State<OrderFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _status = 'pending';
  double _total = 0;

  void submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    final vm = Provider.of<OrderViewModel>(context, listen: false);
    try {
      await vm.addOrder(customerName: _name, total: _total, status: _status);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Order created')));
      Navigator.of(context).pop();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('New Order')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              decoration: InputDecoration(labelText: 'Customer Name'),
              validator: (v) => (v != null && v.trim().isNotEmpty) ? null : 'Enter name',
              onSaved: (v) => _name = v!.trim(),
            ),
            TextFormField(
              decoration: InputDecoration(labelText: 'Total Amount'),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              validator: (v) => (v != null && double.tryParse(v) != null) ? null : 'Enter valid amount',
              onSaved: (v) => _total = double.parse(v!),
            ),
            DropdownButtonFormField<String>(
              value: _status,
              items: ['pending', 'processing', 'completed', 'cancelled']
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (v) => setState(() => _status = v!),
              decoration: InputDecoration(labelText: 'Status'),
            ),
            SizedBox(height: 16),
            ElevatedButton(onPressed: submit, child: Text('Create')),
          ]),
        ),
      ),
    );
  }
}
