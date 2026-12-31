import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.phone_android),
              title: Text(AppConstants.appName),
              subtitle: Text('Version ${AppConstants.appVersion} (${AppConstants.packageId})'),
            ),
          ),
          SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Icon(Icons.wifi_off),
              title: Text('Offline-first design'),
              subtitle: Text('Runs locally on Android without requiring internet access.'),
            ),
          ),
        ],
      ),
    );
  }
}
