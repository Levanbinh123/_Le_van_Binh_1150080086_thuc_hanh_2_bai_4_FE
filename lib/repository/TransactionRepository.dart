import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:thuc_hanh_2/model/transaction.dart';


class TransactionRepository {
  final String baseUrl;

  TransactionRepository({required this.baseUrl});

  Future<List<Transaction>> fetchTransactions() async {
    final response = await http.get(Uri.parse('$baseUrl/api/transactions'));
    if (response.statusCode == 200) {
      List<dynamic> jsonData = jsonDecode(response.body);
      return jsonData.map((e) => Transaction.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load transactions");
    }
  }

  Future<Map<String, double>> fetchSummary() async {
    final response = await http.get(Uri.parse('$baseUrl/api/transactions/summary'));
    if (response.statusCode == 200) {
      List<dynamic> jsonData = jsonDecode(response.body);
      Map<String, double> summary = {};
      for (var item in jsonData) {
        summary[item['category']] = (item['total'] as num).toDouble();
      }
      return summary;
    } else {
      throw Exception("Failed to load summary");
    }
  }

  Future<Transaction> addTransaction(Transaction transaction) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/transactions'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(transaction.toJson()),
    );
    if (response.statusCode == 201) {
      return Transaction.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to add transaction");
    }
  }
}
