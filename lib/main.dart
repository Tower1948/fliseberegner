import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'forside.dart';

void main() {
  runApp(const FliseberegnerApp());
}

class FliseberegnerApp extends StatelessWidget {
  const FliseberegnerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fliseberegner',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
      ),

      // Vis forsiden ved opstart
      home: Builder(
        builder: (context) => Forside(
          onStart: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const WebPage(),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Den eksisterende HTML-beregner
class WebPage extends StatefulWidget {
  const WebPage({super.key});

  @override
  State<WebPage> createState() => _WebPageState();
}

class _WebPageState extends State<WebPage> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(
        Uri.parse(
          'https://e-lector.dk/wp-content/Fliseberegner/Fliseberegner.html',
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fliseberegner'),
      ),
      body: WebViewWidget(
        controller: controller,
      ),
    );
  }
}