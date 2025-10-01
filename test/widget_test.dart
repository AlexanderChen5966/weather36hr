import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:weather36hr/presentation/states/weather_view_state.dart';
import 'package:weather36hr/presentation/viewmodels/weather_view_model.dart';
import 'package:weather36hr/presentation/views/weather_page.dart';

void main() {
  testWidgets('Weather page shows idle prompt by default', (tester) async {
    final viewModel = _FakeWeatherViewModel();
    await tester.pumpWidget(
      MaterialApp(
        home: WeatherPage(viewModel: viewModel),
      ),
    );

    expect(find.text('請輸入台灣縣市'), findsOneWidget);

    await viewModel.dispose();
  });
}

class _FakeWeatherViewModel implements WeatherViewModel {
  _FakeWeatherViewModel() {
    _controller.add(_state);
  }

  final _controller = StreamController<WeatherViewState>.broadcast();
  final WeatherViewState _state = const WeatherIdleState();

  @override
  WeatherViewState get currentState => _state;

  @override
  Stream<WeatherViewState> get states => _controller.stream;

  @override
  Future<void> dispose() async {
    await _controller.close();
  }

  @override
  Future<void> loadWeather(String locationAlias) async {
    // no-op for test
  }

  @override
  Future<void> reset() async {}
}
