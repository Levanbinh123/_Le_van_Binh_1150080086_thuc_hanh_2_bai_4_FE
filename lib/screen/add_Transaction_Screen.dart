import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thuc_hanh_2/model/transaction.dart';
import 'package:thuc_hanh_2/viewModel/transaction_View_Model.dart';


class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  _AddTransactionScreenState createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _categoryController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final vm = context.read<TransactionViewModel>();

    return Scaffold(
      appBar: AppBar(title: Text("Thêm giao dịch")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _categoryController,
                decoration: InputDecoration(labelText: "Danh mục"),
                validator: (value) => value!.isEmpty ? "Nhập danh mục" : null,
              ),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: "Số tiền"),
                validator: (value) => value!.isEmpty ? "Nhập số tiền" : null,
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final transaction = Transaction(
                      category: _categoryController.text,
                      amount: double.parse(_amountController.text),
                      date: _selectedDate,
                    );
                    await vm.addTransaction(transaction);
                    Navigator.pop(context, true);
                  }
                },
                child: Text("Thêm"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
