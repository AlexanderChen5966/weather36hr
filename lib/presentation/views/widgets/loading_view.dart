import 'package:flutter/material.dart';

/// Displays a lightweight inline loading indicator.
class WeatherLoadingView extends StatelessWidget {
  const WeatherLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(),
          ),
          SizedBox(height: 16),
          Text('Fetching the latest forecast...'),
        ],
      ),
    );
  }
}
