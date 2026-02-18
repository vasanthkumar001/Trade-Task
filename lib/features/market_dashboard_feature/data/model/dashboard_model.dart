import 'package:sample_task/features/market_dashboard_feature/domain/entity/dashboard_entity.dart';

class DashboardModel {
  final String symbol;
  final double currentPrice;
  final double priceChange;
  final int volume;

  DashboardModel({
    required this.symbol,
    required this.currentPrice,
    required this.priceChange,
    required this.volume,
  });

  DashboardModel copyWith({double? currentPrice, double? priceChange}) {
    return DashboardModel(
      symbol: symbol,
      currentPrice: currentPrice ?? this.currentPrice,
      priceChange: priceChange ?? this.priceChange,
      volume: volume,
    );
  }

  DashboardEntity toEntity() {
    return DashboardEntity(
      symbol: symbol,
      currentPrice: currentPrice,
      priceChange: priceChange,
      volume: volume,
    );
  }
}
