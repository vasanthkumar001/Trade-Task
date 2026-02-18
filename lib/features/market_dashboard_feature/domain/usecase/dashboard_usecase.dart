import 'dart:math';

import 'package:sample_task/features/market_dashboard_feature/data/model/dashboard_model.dart';
import 'package:sample_task/features/market_dashboard_feature/domain/repository/dashboard_repository.dart';

class DashboardDataUseCase {
  final DashboardRepository repository;

  DashboardDataUseCase(this.repository);

  List<DashboardModel> call() {
    return repository.fetchData();
  }
}

class UpdateStockPricesUseCase {
  final Random _random = Random();

  List<DashboardModel> call(List<DashboardModel> stocks) {
    return stocks.map((stock) {
      double change = (_random.nextDouble() * 4 - 2);
      change = double.parse(change.toStringAsFixed(2));

      double newPrice = stock.currentPrice + change;
      newPrice = double.parse(newPrice.toStringAsFixed(2));

      return stock.copyWith(currentPrice: newPrice, priceChange: change);
    }).toList();
  }
}
