import "dart:convert";

class Stock {
  final String symbol;
  final double lastClosePrice;
  final double percentChange;

  Stock({
    required this.symbol,
    required this.lastClosePrice,
    required this.percentChange,
  });
}

class MetaData {
  final String information;
  final String symbol;
  final DateTime lastRefreshed;
  final String outputSize;
  final String timeZone;

  MetaData({
    required this.information,
    required this.symbol,
    required this.lastRefreshed,
    required this.outputSize,
    required this.timeZone,
  });

  factory MetaData.fromJson(Map<String, dynamic> json) {
    return MetaData(
      information: json["1. Information"],
      symbol: json["2. Symbol"],
      lastRefreshed: DateTime.parse(json["3. Last Refreshed"]),
      outputSize: json["4. Output Size"],
      timeZone: json["5. Time Zone"],
    );
  }
}

class DailyBar {
  final DateTime date;
  final double open;
  final double high;
  final double low;
  final double close;
  final int volume;

  DailyBar({
    required this.date,
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    required this.volume,
  });

  factory DailyBar.fromAlphaVantage(
      String dateStr, Map<String, dynamic> day) {
    return DailyBar(
      date: DateTime.parse(dateStr),
      open: double.parse(day['1. open']),
      high: double.parse(day['2. high']),
      low: double.parse(day['3. low']),
      close: double.parse(day['4. close']),
      volume: int.parse(day['5. volume']),
    );
  }

  double get percentChange {
    return ((close - open) / open) * 100;
  }
}

class AlphaVantageDailyResponse {
  final MetaData meta;
  final List<DailyBar> bars; 

  AlphaVantageDailyResponse({
    required this.meta,
    required this.bars,
  });

  factory AlphaVantageDailyResponse.fromJson(
      Map<String, dynamic> json) {
    final metaJson =
        (json['Meta Data'] as Map).cast<String, dynamic>();

    final seriesJson =
        (json['Time Series (Daily)'] as Map).cast<String, dynamic>();

    final bars = seriesJson.entries.map((entry) {
      return DailyBar.fromAlphaVantage(
        entry.key,
        (entry.value as Map).cast<String, dynamic>(),
      );
    }).toList();

    bars.sort((a, b) => b.date.compareTo(a.date));

    return AlphaVantageDailyResponse(
      meta: MetaData.fromJson(metaJson),
      bars: bars,
    );
  }

  static AlphaVantageDailyResponse fromRawJson(String raw) {
    return AlphaVantageDailyResponse.fromJson(
      jsonDecode(raw),
    );
  }

  Stock get latestStock {
    if (bars.isEmpty) {
      throw Exception("No daily bar data available");
    }

    final latestBar = bars.first;

    return Stock(
      symbol: meta.symbol,
      lastClosePrice: latestBar.close,
      percentChange: latestBar.percentChange,
    );
  }
}
