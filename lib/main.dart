import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Deep Link Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _status = '';
  final Uri _deepLinkUri = Uri.parse('khizmatapp://sso?code=123&state=xyz'); // App A's scheme

  Future<void> _openDeepLink() async {
    try {
      if (await canLaunchUrl(_deepLinkUri)) {
        final bool launched = await launchUrl(
          _deepLinkUri,
          mode: LaunchMode.externalApplication,
        );

        setState(() {
          _status = launched
              ? 'Deep link opened successfully.'
              : 'Unable to open the target app.';
        });
      } else {
        setState(() {
          _status = 'App A not found. Is it installed?';
        });
      }
    } catch (error) {
      setState(() {
        _status = 'Error opening deep link: $error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Deep Link Demo'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Open another app',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    // const SizedBox(height: 12),
                    // const Text(
                    //   'Tap the button below to launch the other app using a custom URI scheme. '
                    //   'Update the URI to match the target app you want to open.',
                    // ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _openDeepLink,
                      icon: const Icon(Icons.open_in_new,color: Colors.white,),
                      label: const Text(
                        'Open target app',
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'URI: ${_deepLinkUri.toString()}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              _status,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
