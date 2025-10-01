import 'package:flutter/material.dart';

/// Shown when no search has been initiated yet.
class WeatherEmptyView extends StatelessWidget {
  const WeatherEmptyView({
    super.key,
    required this.onSearch,
  });

  final Future<void> Function(String location) onSearch;

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search, size: 48),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Enter city or county',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.search,
              onSubmitted: onSearch,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => onSearch(controller.text),
              child: const Text('Check Forecast'),
            ),
          ],
        ),
      ),
    );
  }
}
