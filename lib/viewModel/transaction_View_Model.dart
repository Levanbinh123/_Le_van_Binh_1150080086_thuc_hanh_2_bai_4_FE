import 'package:flutter/material.dart';
import 'package:thuc_hanh_2/model/transaction.dart';
import 'package:thuc_hanh_2/repository/TransactionRepository.dart';


class TransactionViewModel extends ChangeNotifier {
  final TransactionRepository repository;

  TransactionViewModel({required this.repository}) {
    fetchAll();
  }

  List<Transaction> _transactions = [];
  Map<String, double> _summary = {};
  bool _loading = true;

  List<Transaction> get transactions => _transactions;
  Map<String, double> get summary => _summary;
  bool get loading => _loading;

  Future<void> fetchAll() async {
    _loading = true;
    notifyListeners();

    _transactions = await repository.fetchTransactions();
    _summary = await repository.fetchSummary();

    _loading = false;
    notifyListeners();
  }

  Future<void> addTransaction(Transaction transaction) async {
    await repository.addTransaction(transaction);
    await fetchAll(); // reload dữ liệu
  }
}
