import 'package:dio/dio.dart';

import 'package:weather36hr/data/dto/forecast_response.dart';

/// 定義向中央氣象局取得預報資料的服務介面。
abstract class WeatherApiService {
  /// 取得指定地點的今明 36 小時預報。
  ///
  /// 實作需設定 Dio 請求、帶入授權並回傳解析後的 [ForecastResponseDto]；
  /// 傳輸層錯誤應轉換成定義好的錯誤型別往上拋出。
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
        error: '回傳內容為空',
        type: DioExceptionType.badResponse,
      );
    }

    return ForecastResponseDto.fromJson(data);
  }
}
