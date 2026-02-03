import 'dart:io';
import 'dart:math';

import 'package:alarm/alarm.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

setAlarm(DateTime dateTime, int eventID) async {
  if (kDebugMode) {
    print("Event id $eventID");
  }
  final alarmSettings = AlarmSettings(
      id: eventID,
      dateTime: dateTime,
      assetAudioPath: 'assets/sounds/alarm.wav',
      loopAudio: false,
      vibrate: true,
      volume: 0.8,
      fadeDuration: 3.0,
      warningNotificationOnKill: Platform.isIOS,
      androidFullScreenIntent: true,
      notificationSettings: NotificationSettings(
        title: 'Pills Remainder',
        body: "You have a pill on ${dateTime.toString()}",
        stopButton: 'Stop',
        icon: 'notification_icon',
      ));
  await Alarm.set(alarmSettings: alarmSettings);
}

setAlarmInDateRange(DateTime startDate, DateTime endDate, int eventId) async {
  for (var date = startDate;
      date.isBefore(endDate.add(const Duration(days: 1)));
      date = date.add(const Duration(days: 1))) {
    setAlarm(date, (eventId * 100000 + Random().nextInt(1000)));
  }
}

DateTime combineDateAndTime(DateTime selectedDate, TimeOfDay selectedTime) {
  return DateTime(
    selectedDate.year,
    selectedDate.month,
    selectedDate.day,
    selectedTime.hour,
    selectedTime.minute,
  );
}
