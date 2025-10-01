import 'package:flutter/material.dart';

import '../../states/weather_view_state.dart';

/// Presents the resolved forecast data to the user.
class WeatherResultView extends StatelessWidget {
  const WeatherResultView({
    super.key,
    required this.data,
  });

  final WeatherViewModelData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final aliasBanner = data.aliasApplied &&
        data.originalQuery != null &&
        data.locationDisplayName != null &&
        data.originalQuery!.trim() != data.locationDisplayName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          data.locationDisplayName ?? '查詢地點',
          style: theme.textTheme.headlineSmall,
        ),
        if (data.datasetDescription != null &&
            data.datasetDescription!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              data.datasetDescription!,
              style: theme.textTheme.bodySmall,
            ),
          ),
        if (aliasBanner)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              '已改為「${data.locationDisplayName}」搜尋（原輸入：${data.originalQuery}）',
              style: theme.textTheme.bodySmall,
            ),
          ),
        const SizedBox(height: 16),
        Expanded(
          child: data.periodDetails.isEmpty
              ? Center(
                  child: Text(
                    '暫無時段資料，請稍後再試。',
                    style: theme.textTheme.bodyMedium,
                  ),
                )
              : ListView.separated(
                  itemCount: data.periodDetails.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, index) {
                    final detail = data.periodDetails[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: _WeatherPeriodDetail(detail: detail),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _WeatherPeriodDetail extends StatelessWidget {
  const _WeatherPeriodDetail({required this.detail});

  final WeatherPeriodDetailViewModel detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          detail.timeRange,
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        _LabeledValue(label: 'Wx', value: detail.weather),
        _LabeledValue(label: 'Min~MaxT', value: detail.temperature),
        _LabeledValue(label: 'PoP%', value: detail.pop),
        _LabeledValue(label: 'CI', value: detail.comfort),
      ],
    );
  }
}

class _LabeledValue extends StatelessWidget {
  const _LabeledValue({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: theme.textTheme.labelMedium,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
