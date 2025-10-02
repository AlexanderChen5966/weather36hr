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
  String _lastQuery = '臺北市';
  final TextEditingController _controller = TextEditingController();

  bool get _isLoading => _state is WeatherLoadingState;

  @override
  void initState() {
    super.initState();
    _state = widget.viewModel.currentState;
    _stream = widget.viewModel.states;
    _subscription = _stream.listen((event) {
      if (!mounted) return;
      setState(() => _state = event);
      if (event is WeatherLoadedState) {
        final model = event.model;
        final candidate = model.originalQuery ?? model.locationDisplayName;
        if (candidate != null && candidate.isNotEmpty) {
          _lastQuery = candidate;
        }
      }
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    _controller.dispose();
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('今明36小時天氣'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: '請輸入縣市名稱，如：臺北市',
                      border: OutlineInputBorder(),
                    ),
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _submitSearch(),
                    enabled: !_isLoading,
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: _isLoading ? null : _submitSearch,
                  icon: const Icon(Icons.search),
                  label: const Text('搜尋'),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: _buildBodyForState(_state),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBodyForState(WeatherViewState state) {
    switch (state) {
      case WeatherIdleState():
        return const WeatherEmptyView();
      case WeatherLoadingState():
        return const WeatherLoadingView();
      case WeatherLoadedState(:final model):
        return WeatherResultView(data: model);
      case WeatherErrorState(:final type):
        return WeatherErrorView(
          type: type,
          onRetry: () => widget.viewModel
              .loadWeather(_lastQuery.isEmpty ? '臺北市' : _lastQuery),
          onClear: () async {
            _controller.clear();
            _lastQuery = '臺北市';
            await widget.viewModel.reset();
          },
        );
    }
  }

  Future<void> _handleSearch(String value) async {
    final trimmed = value.trim();
    if (trimmed.isNotEmpty) {
      _lastQuery = trimmed;
    }
    await widget.viewModel.loadWeather(value);
  }

  Future<void> _submitSearch() async {
    await _handleSearch(_controller.text);
  }
}
