// lib/stock_model.dart

class Stock {
  final String symbol;
  final String name;
  final String logoUrl;
  final double price;
  final double change; // Daily change value
  final double changePercent; // Daily change percentage

  Stock({
    required this.symbol,
    required this.name,
    required this.logoUrl,
    required this.price,
    required this.change,
    required this.changePercent,
  });
}