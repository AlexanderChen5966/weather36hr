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
    final periods = data.periodSummaries;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          data.locationDisplayName ?? 'Selected Location',
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        if (periods.isEmpty)
          Text(
            'Upcoming forecast windows will appear once available.',
            style: theme.textTheme.bodyMedium,
          )
        else
          Expanded(
            child: ListView.separated(
              itemCount: periods.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, index) {
                final summary = periods[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      summary,
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
