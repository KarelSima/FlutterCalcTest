import 'dart:convert';

WeatherModel weatherModelFromJson(String str) =>
    WeatherModel.fromJson(json.decode(str));

String weatherModelToJson(WeatherModel data) => json.encode(data.toJson());

class WeatherModel {
  double? latitude;
  double? longitude;
  double? generationtimeMs;
  int? utcOffsetSeconds;
  String? timezone;
  String? timezoneAbbreviation;
  double? elevation;
  CurrentUnits? currentUnits;
  Current? current;
  HourlyUnits? hourlyUnits;
  Hourly? hourly;

  WeatherModel({
    this.latitude,
    this.longitude,
    this.generationtimeMs,
    this.utcOffsetSeconds,
    this.timezone,
    this.timezoneAbbreviation,
    this.elevation,
    this.currentUnits,
    this.current,
    this.hourlyUnits,
    this.hourly,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) => WeatherModel(
    latitude: json["latitude"]?.toDouble(),
    longitude: json["longitude"]?.toDouble(),
    generationtimeMs: json["generationtime_ms"]?.toDouble(),
    utcOffsetSeconds: json["utc_offset_seconds"],
    timezone: json["timezone"],
    timezoneAbbreviation: json["timezone_abbreviation"],
    elevation: json["elevation"]?.toDouble(),
    currentUnits: json["current_units"] == null
        ? null
        : CurrentUnits.fromJson(json["current_units"]),
    current: json["current"] == null ? null : Current.fromJson(json["current"]),
    hourlyUnits: json["hourly_units"] == null
        ? null
        : HourlyUnits.fromJson(json["hourly_units"]),
    hourly: json["hourly"] == null ? null : Hourly.fromJson(json["hourly"]),
  );

  Map<String, dynamic> toJson() => {
    "latitude": latitude,
    "longitude": longitude,
    "generationtime_ms": generationtimeMs,
    "utc_offset_seconds": utcOffsetSeconds,
    "timezone": timezone,
    "timezone_abbreviation": timezoneAbbreviation,
    "elevation": elevation,
    "current_units": currentUnits?.toJson(),
    "current": current?.toJson(),
    "hourly_units": hourlyUnits?.toJson(),
    "hourly": hourly?.toJson(),
  };
}

class Current {
  String? time;
  int? interval;
  double? temperature2M;
  double? windSpeed10M;

  Current({this.time, this.interval, this.temperature2M, this.windSpeed10M});

  factory Current.fromJson(Map<String, dynamic> json) => Current(
    time: json["time"],
    interval: json["interval"],
    temperature2M: json["temperature_2m"]?.toDouble(),
    windSpeed10M: json["wind_speed_10m"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "time": time,
    "interval": interval,
    "temperature_2m": temperature2M,
    "wind_speed_10m": windSpeed10M,
  };
}

class CurrentUnits {
  String? time;
  String? interval;
  String? temperature2M;
  String? windSpeed10M;

  CurrentUnits({
    this.time,
    this.interval,
    this.temperature2M,
    this.windSpeed10M,
  });

  factory CurrentUnits.fromJson(Map<String, dynamic> json) => CurrentUnits(
    time: json["time"],
    interval: json["interval"],
    temperature2M: json["temperature_2m"],
    windSpeed10M: json["wind_speed_10m"],
  );

  Map<String, dynamic> toJson() => {
    "time": time,
    "interval": interval,
    "temperature_2m": temperature2M,
    "wind_speed_10m": windSpeed10M,
  };
}

class Hourly {
  List<String>? time;
  List<double>? temperature2M;
  List<int>? relativeHumidity2M;
  List<double>? windSpeed10M;

  Hourly({
    this.time,
    this.temperature2M,
    this.relativeHumidity2M,
    this.windSpeed10M,
  });

  factory Hourly.fromJson(Map<String, dynamic> json) => Hourly(
    time: json["time"] == null
        ? []
        : List<String>.from(json["time"]!.map((x) => x)),
    temperature2M: json["temperature_2m"] == null
        ? []
        : List<double>.from(json["temperature_2m"]!.map((x) => x?.toDouble())),
    relativeHumidity2M: json["relative_humidity_2m"] == null
        ? []
        : List<int>.from(json["relative_humidity_2m"]!.map((x) => x)),
    windSpeed10M: json["wind_speed_10m"] == null
        ? []
        : List<double>.from(json["wind_speed_10m"]!.map((x) => x?.toDouble())),
  );

  Map<String, dynamic> toJson() => {
    "time": time == null ? [] : List<dynamic>.from(time!.map((x) => x)),
    "temperature_2m": temperature2M == null
        ? []
        : List<dynamic>.from(temperature2M!.map((x) => x)),
    "relative_humidity_2m": relativeHumidity2M == null
        ? []
        : List<dynamic>.from(relativeHumidity2M!.map((x) => x)),
    "wind_speed_10m": windSpeed10M == null
        ? []
        : List<dynamic>.from(windSpeed10M!.map((x) => x)),
  };
}

class HourlyUnits {
  String? time;
  String? temperature2M;
  String? relativeHumidity2M;
  String? windSpeed10M;

  HourlyUnits({
    this.time,
    this.temperature2M,
    this.relativeHumidity2M,
    this.windSpeed10M,
  });

  factory HourlyUnits.fromJson(Map<String, dynamic> json) => HourlyUnits(
    time: json["time"],
    temperature2M: json["temperature_2m"],
    relativeHumidity2M: json["relative_humidity_2m"],
    windSpeed10M: json["wind_speed_10m"],
  );

  Map<String, dynamic> toJson() => {
    "time": time,
    "temperature_2m": temperature2M,
    "relative_humidity_2m": relativeHumidity2M,
    "wind_speed_10m": windSpeed10M,
  };
}
