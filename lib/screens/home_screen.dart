import 'package:flutter/material.dart';

import 'package:sourceva/utils/app_constants.dart';
import 'package:sourceva/widgets/app_status_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Project setup complete',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Folder structure and local storage layers are configured for Android.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            const AppStatusCard(
              label: 'Application Name',
              value: AppConstants.appName,
              icon: Icons.apps_rounded,
            ),
            const SizedBox(height: 12),
            const AppStatusCard(
              label: 'Package Name',
              value: AppConstants.packageName,
              icon: Icons.inventory_2_outlined,
            ),
            const SizedBox(height: 12),
            const AppStatusCard(
              label: 'App ID',
              value: '${AppConstants.appId}',
              icon: Icons.tag_rounded,
            ),
            const SizedBox(height: 12),
            const AppStatusCard(
              label: 'Local Storage',
              value: 'SQLite (${AppConstants.databaseName}) + Local JSON',
              icon: Icons.storage_rounded,
            ),
          ],
        ),
      ),
    );
  }
}
