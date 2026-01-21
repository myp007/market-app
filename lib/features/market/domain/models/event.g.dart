// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Event _$EventFromJson(Map<String, dynamic> json) => Event(
  eventId: json['eventId'] as String,
  title: json['title'] as String,
  subTitle: json['subTitle'] as String?,
  startTime: DateTime.parse(json['startTime'] as String),
  status: json['status'] as String,
  categoryId: json['categoryId'] as String,
  categoryName: json['categoryName'] as String?,
  totalVolume: (json['totalVolume'] as num?)?.toDouble(),
  marketCount: (json['marketCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$EventToJson(Event instance) => <String, dynamic>{
  'eventId': instance.eventId,
  'title': instance.title,
  'subTitle': instance.subTitle,
  'startTime': instance.startTime.toIso8601String(),
  'status': instance.status,
  'categoryId': instance.categoryId,
  'categoryName': instance.categoryName,
  'totalVolume': instance.totalVolume,
  'marketCount': instance.marketCount,
};
