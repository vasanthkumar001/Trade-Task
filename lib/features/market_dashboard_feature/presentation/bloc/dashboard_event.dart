abstract class DashboardEvent {}

class DashboardLoginEvent extends DashboardEvent {}

class DashboardUpdatePricesEvent extends DashboardEvent {}

class BuyStockEvent extends DashboardEvent {
  final String symbol;
  final double currentPrice;
  final double priceChange;
  final int volume;

  BuyStockEvent({
    required this.symbol,
    required this.currentPrice,
    required this.priceChange,
    required this.volume,
  });
}
