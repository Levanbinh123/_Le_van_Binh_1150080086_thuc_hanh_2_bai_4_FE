import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thuc_hanh_2/repository/TransactionRepository.dart';
import 'package:thuc_hanh_2/viewModel/transaction_View_Model.dart';
import 'screen/main_Screen.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Khởi tạo Provider ở cấp cao nhất để toàn bộ app có thể truy cập
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<TransactionViewModel>(
          create: (_) => TransactionViewModel(
            repository: TransactionRepository(baseUrl: "http://localhost:8080"),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Quản lý Chi tiêu Cá nhân',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.blue),
        home: MainScreen(),
      ),
    );
  }
}
