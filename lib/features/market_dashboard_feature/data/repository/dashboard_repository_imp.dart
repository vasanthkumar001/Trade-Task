import 'package:sample_task/features/market_dashboard_feature/data/model/dashboard_model.dart';
import 'package:sample_task/features/market_dashboard_feature/domain/repository/dashboard_repository.dart';

class DashboardRepositoryImp extends DashboardRepository {
  @override
  List<DashboardModel> fetchData() {
    return [
      DashboardModel(
        symbol: "NIFTY 50",
        volume: 50,
        currentPrice: 10,
        priceChange: 0,
      ),
      DashboardModel(
        symbol: "TATA MOTORS",
        volume: 25,
        currentPrice: 80,
        priceChange: 0,
      ),
      DashboardModel(
        symbol: "RELIANCE",
        volume: 15,
        currentPrice: 100,
        priceChange: 0,
      ),
      DashboardModel(
        symbol: "INFOSYS",
        volume: 5,
        currentPrice: 50,
        priceChange: 0,
      ),
      DashboardModel(
        symbol: "HDFC BANK",
        volume: 58,
        currentPrice: 90,
        priceChange: 0,
      ),
    ];
  }
}
