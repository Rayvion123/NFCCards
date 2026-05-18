import 'package:flutter/material.dart';

class BusinessHour {
  String day;
  bool isOpen;
  TimeOfDay? open;
  TimeOfDay? close;

  BusinessHour({
    required this.day,
    this.isOpen = false,
    this.open,
    this.close,
  });

  factory BusinessHour.fromMap(Map<String, dynamic> map) {
    return BusinessHour(
      day: map["day"] ?? "",
      isOpen: map["isOpen"] ?? false,
      open: map["open"] != null ? _parseTime(map["open"]) : null,
      close: map["close"] != null ? _parseTime(map["close"]) : null,
    );
  }




  Map<String, dynamic> toJson() {
    return {
      "day": day,
      "isOpen": isOpen,
      "open": open != null ? _formatTime(open!) : null,
      "close": close != null ? _formatTime(close!) : null,
    };
  }

  static TimeOfDay _parseTime(String time) {
    final parts = time.split(":");

    return TimeOfDay(
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
    );
  }

  static String _formatTime(TimeOfDay time) {
    return "${time.hour}:${time.minute}";
  }
}