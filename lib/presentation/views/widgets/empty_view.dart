import 'package:flutter/material.dart';

/// 尚未啟動搜尋時顯示的提示畫面。
class WeatherEmptyView extends StatelessWidget {
  const WeatherEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.landscape, size: 64),
          const SizedBox(height: 16),
          Text(
            '輸入臺灣縣市名稱即可查詢今明36小時天氣',
            style: theme.textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          // const SizedBox(height: 8),
          // Text(
          //   '支援台／臺別名，自動幫您匹配正名。',
          //   style: theme.textTheme.bodySmall,
          //   textAlign: TextAlign.center,
          // ),
        ],
      ),
    );
  }
}
