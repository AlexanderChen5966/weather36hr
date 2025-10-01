import 'package:dio/dio.dart';

import 'package:weather36hr/data/dto/forecast_response.dart';

/// Defines the contract for retrieving forecast data from the CWA API.
abstract class WeatherApiService {
  /// Fetch the 36-hour forecast for a given [locationName].
  ///
  /// Implementations will configure Dio requests, attach authentication, and
  /// return a hydrated [ForecastResponseDto] without throwing transport errors
  /// directly. Failures should surface through typed error handling in higher
  /// layers.
  Future<ForecastResponseDto> fetchForecast({
    required String locationName,
    required String authorization,
  });
}

class DioWeatherApiService implements WeatherApiService {
  DioWeatherApiService({
    Dio? dio,
    String? baseUrl,
  }) : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: baseUrl ?? 'https://opendata.cwa.gov.tw',
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 15),
                responseType: ResponseType.json,
              ),
            );

  final Dio _dio;

  @override
  Future<ForecastResponseDto> fetchForecast({
    required String locationName,
    required String authorization,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/v1/rest/datastore/F-C0032-001',
      queryParameters: <String, dynamic>{
        'Authorization': authorization,
        'locationName': locationName,
        'format': 'JSON',
      },
    );

    final data = response.data;
    if (data == null) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: 'Empty response body',
        type: DioExceptionType.badResponse,
      );
    }

    return ForecastResponseDto.fromJson(data);
  }
}
