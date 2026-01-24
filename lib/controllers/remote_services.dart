import 'package:dio/dio.dart';
import '../models/stock.dart';

class RemoteServices {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://www.alphavantage.co",
    ),
  );

  static Future<AlphaVantageDailyResponse> getStockPrices(
      String symbol) async {
    final response = await dio.get(
      "/query",
      queryParameters: {
        "function": "TIME_SERIES_DAILY",
        "symbol": symbol,
        "apikey": "VRPSSNJICLSJMM08",
      },
    );

    return AlphaVantageDailyResponse.fromJson(
      response.data,
    );
  }
}
