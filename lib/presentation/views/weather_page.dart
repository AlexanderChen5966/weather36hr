import 'dart:async';

import 'package:flutter/material.dart';

import '../states/weather_view_state.dart';
import '../viewmodels/weather_view_model.dart';
import 'widgets/empty_view.dart';
import 'widgets/error_view.dart';
import 'widgets/loading_view.dart';
import 'widgets/result_view.dart';

/// Top-level page that renders weather data based on the current view state.
class WeatherPage extends StatefulWidget {
  const WeatherPage({
    super.key,
    required this.viewModel,
  });

  final WeatherViewModel viewModel;

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  late WeatherViewState _state;
  late final Stream<WeatherViewState> _stream;
  late final StreamSubscription<WeatherViewState> _subscription;

  @override
  void initState() {
    super.initState();
    _state = widget.viewModel.currentState;
    _stream = widget.viewModel.states;
    _subscription = _stream.listen((event) {
      if (!mounted) return;
      setState(() => _state = event);
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather 36Hr'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: _buildBodyForState(_state),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => widget.viewModel.loadWeather('台北市'),
        child: const Icon(Icons.refresh),
      ),
    );
  }

  Widget _buildBodyForState(WeatherViewState state) {
    switch (state) {
      case WeatherIdleState():
        return WeatherEmptyView(
          onSearch: widget.viewModel.loadWeather,
        );
      case WeatherLoadingState():
        return const WeatherLoadingView();
      case WeatherLoadedState(:final model):
        return WeatherResultView(data: model);
      case WeatherErrorState(:final type):
        return WeatherErrorView(
          type: type,
          onRetry: () => widget.viewModel.loadWeather('台北市'),
        );
    }
  }
}
