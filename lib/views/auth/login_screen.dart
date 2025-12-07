import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/auth_viewmodel.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  String email = '', password = '';

  void submit() async {
    final vm = Provider.of<AuthViewModel>(context, listen: false);
    if (!_form.currentState!.validate()) return;
    _form.currentState!.save();
    await vm.login(email.trim(), password);
    if (vm.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(vm.error!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AuthViewModel>(context);
    return Scaffold(
      body: LayoutBuilder(builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;
        return Center(
          child: Card(
            elevation: 6,
            margin: EdgeInsets.all(16),
            child: Container(
              width: isWide ? 500 : double.infinity,
              padding: EdgeInsets.all(16),
              child: Form(
                key: _form,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text('Sign In', style: Theme.of(context).textTheme.headlineSmall),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Email'),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => v != null && v.contains('@') ? null : 'Enter a valid email',
                    onSaved: (v) => email = v ?? '',
                  ),
                  SizedBox(height: 8),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Password'),
                    obscureText: true,
                    validator: (v) => (v != null && v.length >= 6) ? null : 'Min 6 chars',
                    onSaved: (v) => password = v ?? '',
                  ),
                  SizedBox(height: 16),
                  vm.isLoading
                      ? CircularProgressIndicator()
                      : ElevatedButton(onPressed: submit, child: Text('Login')),
                ]),
              ),
            ),
          ),
        );
      }),
    );
  }
}
