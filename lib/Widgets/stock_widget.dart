  import 'package:flutter/material.dart';
  import 'package:mini_project_5thsem/Helpers/screen_size.dart';
import 'package:mini_project_5thsem/Helpers/slide_navigator.dart';
  import 'package:mini_project_5thsem/Provider/search_bar_provider.dart';
  import 'package:mini_project_5thsem/Provider/theme_changer_provider.dart';
import 'package:mini_project_5thsem/Screens/streamlit_view.dart';
  import 'package:mini_project_5thsem/Theme/color_config.dart';
  import 'package:provider/provider.dart';
  import '../API_logic/stock_model.dart'; // Import your Stock model
  import '../API_logic/stock_service.dart'; // Import your Stock service

  /// Widget that fetches and displays a list of popular stocks with live filtering
  class PopularStocksWidget extends StatefulWidget {
    final String searchQuery;
    final void Function(String symbol)? onStockSelected;

    const PopularStocksWidget({super.key, required this.searchQuery, this.onStockSelected});

    @override
    State<PopularStocksWidget> createState() => _PopularStocksWidgetState();
  }

  class _PopularStocksWidgetState extends State<PopularStocksWidget> {
    late Future<List<Stock>> _stocksFuture;

    @override
    void initState() {
      super.initState();
      _stocksFuture = StockService.fetchPopularStocks();
    }

    @override
    Widget build(BuildContext context) {
      return FutureBuilder<List<Stock>>(
        future: _stocksFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildLoadingShimmer();
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else if (snapshot.hasData) {
            final query = widget.searchQuery.trim().toLowerCase();
            final allStocks = snapshot.data!;
            final filteredStocks = allStocks.where((stock) {
              return stock.name.toLowerCase().contains(query) ||
                  stock.symbol.toLowerCase().contains(query);
            }).toList();

            if (filteredStocks.isEmpty) {
              return const Center(child: Text("No matching stocks found"));
            }

            return ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
              physics: const BouncingScrollPhysics(),
              shrinkWrap: true,
              itemCount: filteredStocks.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                return _StockCard(stock: filteredStocks[index]);
              },
            );
          } else {
            return const Center(child: Text('No stocks found.'));
          }
        },
      );
    }

    /// Builds a loading placeholder list (shimmer style)
    Widget _buildLoadingShimmer() {
      return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: 10,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundColor: Color(0xFFE0E0E0),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(width: 100, height: 16, color: const Color(0xFFE0E0E0)),
                      const SizedBox(height: 8),
                      Container(width: 50, height: 14, color: const Color(0xFFE0E0E0)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(width: 70, height: 16, color: const Color(0xFFE0E0E0)),
                    const SizedBox(height: 8),
                    Container(width: 50, height: 14, color: const Color(0xFFE0E0E0)),
                  ],
                ),
              ],
            ),
          );
        },
      );
    }
  }

  /// Displays a single stock card with logo, name, symbol, price & % change
  class _StockCard extends StatelessWidget {
    final Stock stock;


    const _StockCard({required this.stock,});

    @override
    Widget build(BuildContext context) {
      final themeChanger = Provider.of<ThemeChangerProvider>(context, listen: false);
      final themeQuery = themeChanger.getThemeMode == ThemeMode.light;
      final bool isPositive = stock.changePercent >= 0;
      final Color changeColor = isPositive ? Colors.green : Colors.red;

      ScreenSize.init(context);

      return GestureDetector(
        onTap: () {
          final textChanger = Provider.of<SearchBarProvider>(context, listen: false);
          textChanger.setText = stock.symbol;
          textChanger.setNavigationStatus = true;
          SlideNavigator.next(context, StreamlitViewer(stockSymbol: stock.symbol.toString(),));
        },
        child: Container(
          width: ScreenSize.Width * 85,
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: themeQuery ? Neutral.white : DarkMode.charcoal,
            borderRadius: BorderRadius.circular(30.0),
            boxShadow: [
              themeQuery
                  ? BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 5,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              )
                  : BoxShadow(
                blurRadius: 0,
                spreadRadius: 0,
                color: Neutral.black,
                offset: const Offset(-1, -1),
              ),
            ],
          ),
          child: Row(
            children: [
              // Left Side: Logo
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.grey[200],
                child: stock.logoUrl.isNotEmpty
                    ? ClipOval(
                  child: Image.network(
                    stock.logoUrl,
                    width: 48,
                    height: 48,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.business, color: Colors.grey),
                  ),
                )
                    : const Icon(Icons.business, color: Colors.grey),
              ),
              const SizedBox(width: 12),

              // Middle: Name and Symbol
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stock.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      stock.symbol,
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),

              // Right Side: Price and Change %
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${stock.price.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Row(
                    children: [
                      Icon(
                        isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                        color: changeColor,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${stock.changePercent.toStringAsFixed(2)}%',
                        style: TextStyle(
                          color: changeColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }
  }
