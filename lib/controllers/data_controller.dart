import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:stocks/controllers/remote_services.dart';
import 'dart:async';
import '../models/stock.dart';

class DataController extends GetxController {
  Rxn<AlphaVantageDailyResponse> appleStock = Rxn();
  Rxn<AlphaVantageDailyResponse> googleStock = Rxn();
  Rxn<AlphaVantageDailyResponse> amazonStock = Rxn();

  @override
  void onInit() {
    super.onInit();
    getStockPrices();
  }

  Future<void> getStockPrices() async {
    appleStock.value =
        await RemoteServices.getStockPrices("AAPL");

    Future.delayed(const Duration(seconds: 2), () async {
      googleStock.value =
          await RemoteServices.getStockPrices("GOOGL");
    });

    Future.delayed(const Duration(seconds: 6), () async {
      amazonStock.value =
          await RemoteServices.getStockPrices("AMZN");
    });
  }
}
