import 'package:sample_task/features/market_dashboard_feature/data/model/position_model.dart';

abstract class MarketRepository {
  Future<PositionModel> buyStock({required PositionModel stocks});
}
