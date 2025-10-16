import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class StreamlitViewer extends StatefulWidget {
  final String stockSymbol;
  const StreamlitViewer({super.key, required this.stockSymbol});

  @override
  State<StreamlitViewer> createState() => _StreamlitViewerState();
}

class _StreamlitViewerState extends State<StreamlitViewer> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    // Create WebViewController with JS enabled
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            _setStockSymbol(widget.stockSymbol);
          },
        ),
      )
      ..loadRequest(Uri.parse('https://fincast.streamlit.app/'));
  }

  /// JS function to set stock symbol in Streamlit input
  Future<void> _setStockSymbol(String symbol) async {
    final jsCode = """
    (function() {
      const input = document.getElementById('text_input_1');
      if (input) {
        input.value = '$symbol';
        input.dispatchEvent(new Event('input', { bubbles: true }));
        input.dispatchEvent(new Event('change', { bubbles: true }));
        input.dispatchEvent(new KeyboardEvent('keydown', { key: 'Enter', keyCode: 13, which: 13, bubbles: true }));
      }
    })();
    """;

    try {
      await _controller.runJavaScript(jsCode);
    } catch (e) {
      print("JS error: \$e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Streamlit Viewer')),
      body: WebViewWidget(controller: _controller),
    );
  }
}
