import 'package:flutter/material.dart';

import '../../states/weather_view_state.dart';

/// Displays contextual messaging for categorized failures.
class WeatherErrorView extends StatelessWidget {
  const WeatherErrorView({
    super.key,
    required this.type,
    this.onRetry,
  });

  final WeatherViewErrorType type;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.error_outline,
            size: 56,
            color: theme.colorScheme.error,
          ),
          const SizedBox(height: 16),
          Text(
            _messageFor(type),
            style: theme.textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: onRetry,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  String _messageFor(WeatherViewErrorType value) {
    switch (value) {
      case WeatherViewErrorType.invalidInput:
        return '請確認輸入的城市名稱（台／臺皆可）。';
      case WeatherViewErrorType.network:
        return '網路連線似乎不穩定，請稍後再試。';
      case WeatherViewErrorType.parse:
        return '天氣資料格式異常，稍後再試。';
      case WeatherViewErrorType.notFound:
        return '查無對應的預報資料。';
      case WeatherViewErrorType.unknown:
        return '發生未知錯誤，請稍後再試。';
    }
  }
}
