import 'package:sample_task/features/market_dashboard_feature/data/model/dashboard_model.dart';

abstract class DashboardRepository {
  List<DashboardModel> fetchData();
}
