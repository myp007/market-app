// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'market.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarketOption _$MarketOptionFromJson(Map<String, dynamic> json) => MarketOption(
  name: json['name'] as String,
  price: (json['price'] as num?)?.toDouble(),
);

Map<String, dynamic> _$MarketOptionToJson(MarketOption instance) =>
    <String, dynamic>{'name': instance.name, 'price': instance.price};

Market _$MarketFromJson(Map<String, dynamic> json) => Market(
  id: (json['marketId'] as num).toInt(),
  pdaAddress: json['pdaAddress'] as String?,
  title: json['title'] as String,
  eventTitle: json['eventTitle'] as String?,
  description: json['description'] as String?,
  volume: (json['totalVolumeUsdc'] as num).toDouble(),
  options: (json['outcomes'] as List<dynamic>?)
      ?.map((e) => MarketOption.fromJson(e as Map<String, dynamic>))
      .toList(),
  outcomeCount: (json['outcomeCount'] as num).toInt(),
  mainCategory: json['mainCategory'] as String?,
  subCategory: json['subCategory'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$MarketToJson(Market instance) => <String, dynamic>{
  'marketId': instance.id,
  'pdaAddress': instance.pdaAddress,
  'title': instance.title,
  'eventTitle': instance.eventTitle,
  'description': instance.description,
  'totalVolumeUsdc': instance.volume,
  'outcomes': instance.options,
  'outcomeCount': instance.outcomeCount,
  'mainCategory': instance.mainCategory,
  'subCategory': instance.subCategory,
  'status': instance.status,
};
