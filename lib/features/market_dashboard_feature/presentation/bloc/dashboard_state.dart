import 'package:sample_task/features/market_dashboard_feature/data/model/dashboard_model.dart';
import 'package:sample_task/features/market_dashboard_feature/data/model/position_model.dart';

abstract class DashboardState {}

class DashboardInitialState extends DashboardState {}

class DashboardLoadingState extends DashboardState {}

class DashboardStockState extends DashboardState {
  final List<DashboardModel> stocks;

  DashboardStockState({required this.stocks});

  DashboardStockState copyWith({List<DashboardModel>? stocks}) {
    return DashboardStockState(stocks: stocks ?? this.stocks);
  }
}

class DashboardErrorState extends DashboardState {
  final String message;
  DashboardErrorState({required this.message});
}

class BuyStockSuccessState extends DashboardState {
  final PositionModel positions;

  BuyStockSuccessState({required this.positions});
}

class BuyStockErrorState extends DashboardState {
  final String message;
  final List<PositionModel>? previousPositions;

  BuyStockErrorState({required this.message, this.previousPositions});
}
