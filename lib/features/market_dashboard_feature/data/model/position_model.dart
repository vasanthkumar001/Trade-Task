class PositionModel {
  final String symbol;
  final double entryPrice;
  final double currentPrice;
  final int quantity;

  const PositionModel({
    required this.symbol,
    required this.entryPrice,
    required this.currentPrice,
    required this.quantity,
  });

  double get pnl => (currentPrice - entryPrice) * quantity;

  PositionModel copyWith({double? currentPrice, int? quantity}) {
    return PositionModel(
      symbol: symbol,
      entryPrice: entryPrice,
      currentPrice: currentPrice ?? this.currentPrice,
      quantity: quantity ?? this.quantity,
    );
  }
}
