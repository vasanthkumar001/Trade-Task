class DashboardEntity {
  final String symbol;
  final double currentPrice;
  final double priceChange;
  final int volume;

  const DashboardEntity({
    required this.symbol,
    required this.currentPrice,
    required this.priceChange,
    required this.volume,
  });

  DashboardEntity copyWith({double? currentPrice, double? priceChange}) {
    return DashboardEntity(
      symbol: symbol,
      currentPrice: currentPrice ?? this.currentPrice,
      priceChange: priceChange ?? this.priceChange,
      volume: volume,
    );
  }
}
