import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thuc_hanh_2/repository/TransactionRepository.dart';
import 'package:thuc_hanh_2/screen/PieChartWidget.dart';
import 'package:thuc_hanh_2/screen/add_Transaction_Screen.dart';
import 'package:thuc_hanh_2/viewModel/transaction_View_Model.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TransactionViewModel(
        repository: TransactionRepository(baseUrl: "http://localhost:8080"),
      ),
      child: Scaffold(
        appBar: AppBar(title: Text("Quản lý Chi tiêu Cá nhân")),
        body: Consumer<TransactionViewModel>(
          builder: (context, vm, _) {
            if (vm.loading) return Center(child: CircularProgressIndicator());

            return SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: PieChartWidget(data: vm.summary),
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: vm.transactions.length,
                    itemBuilder: (context, index) {
                      final t = vm.transactions[index];
                      return ListTile(
                        title: Text("${t.category}: ${t.amount}"),
                        subtitle: Text("${t.date.toLocal()}".split(' ')[0]),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add),
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AddTransactionScreen()),
            );
            if (result == true) {
              context.read<TransactionViewModel>().fetchAll();
            }
          },
        ),
      ),
    );
  }
}
