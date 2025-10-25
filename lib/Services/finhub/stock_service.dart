// lib/stock_service.dart

import 'dart:convert';
import 'stock_model.dart';
import 'package:http/http.dart' as http;

class StockService {
  // --- IMPORTANT: YOUR API KEY IS HERE ---
  static const String _apiKey = 'd3o0gc1r01qmj82v9nn0d3o0gc1r01qmj82v9nng';
  // ----------------------------------------------------

  static const String _baseUrl = 'https://finnhub.io/api/v1';

  // --- ERROR FIX ---
  // The _fetchSAndP500Symbols function has been removed because it requires a paid API subscription.
  // We will now use a hardcoded list of popular stocks.

  /// Main function to fetch data for 30 popular stocks.
  static Future<List<Stock>> fetchPopularStocks() async {
    // SOLUTION: Use a fixed list of popular stock symbols. This works perfectly with the free API key.
    final List<String> symbolsToFetch = [
      'AAPL', 'MSFT', 'GOOGL', 'AMZN', 'NVDA', 'TSLA', 'META', 'NFLX', 'JPM',
      'V', 'JNJ', 'WMT', 'PG', 'MA', 'HD', 'DIS', 'PYPL', 'ADBE', 'CRM', 'BAC',
      'CSCO', 'PFE', 'KO', 'INTC', 'T', 'PEP', 'ORCL', 'MCD', 'NKE', 'XOM'
    ]; // List of 30 popular stocks

    // The rest of the code fetches data for each symbol in the list above.
    // We are using a try-catch block to handle errors for individual stocks gracefully.
    List<Stock> stocks = [];
    for (String symbol in symbolsToFetch) {
      try {
        final stock = await fetchStockData(symbol);
        stocks.add(stock);
      } catch (e) {
        // If one stock fails, print the error and continue with the next ones.
        print("Could not fetch data for $symbol. Skipping. Error: $e");
      }
    }
    return stocks;
  }

  /// Fetches all required data (profile and quote) for a single stock symbol.
  /// This function remains unchanged.
  static Future<Stock> fetchStockData(String symbol) async {
    try {
      final responses = await Future.wait([
        http.get(Uri.parse('$_baseUrl/stock/profile2?symbol=$symbol&token=$_apiKey')),
        http.get(Uri.parse('$_baseUrl/quote?symbol=$symbol&token=$_apiKey')),
      ]);

      if (responses[0].statusCode == 200 && responses[1].statusCode == 200) {
        final profile = json.decode(responses[0].body);
        final quote = json.decode(responses[1].body);

        if (profile == null || profile.isEmpty || quote == null || quote.isEmpty || quote['c'] == 0.0) {
          throw Exception('Incomplete data for $symbol');
        }

        return Stock(
          symbol: symbol,
          name: profile['name'] as String? ?? 'N/A',
          logoUrl: profile['logo'] as String? ?? '',
          price: (quote['c'] as num).toDouble(),
          change: (quote['d'] as num).toDouble(),
          changePercent: (quote['dp'] as num).toDouble(),
        );
      } else {
        throw Exception('Failed to load stock data for $symbol');
      }
    } catch (e) {
      // Re-throw the exception to be caught in the main fetchPopularStocks function.
      rethrow;
    }
  }
}