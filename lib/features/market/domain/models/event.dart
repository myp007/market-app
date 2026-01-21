import 'package:json_annotation/json_annotation.dart';
import 'package:nexus_market_app/features/market/domain/models/market.dart';

part 'event.g.dart';

@JsonSerializable()
class Event {
  final String eventId;
  final String title; // e.g. "Lakers vs Warriors"
  final String? subTitle; // e.g. "Today's Match"
  final DateTime startTime;
  final String status; // live, upcoming, etc.
  final String categoryId; // e.g. "honor_of_kings"
  final String? categoryName; // e.g. "Honor of Kings"
  final double? totalVolume;
  final int marketCount;
  
  // Optional: The list of markets belongs to this event
  @JsonKey(ignore: true)
  List<Market> markets;

  Event({
    required this.eventId,
    required this.title,
    this.subTitle,
    required this.startTime,
    required this.status,
    required this.categoryId,
    this.categoryName,
    this.totalVolume,
    this.marketCount = 0,
    this.markets = const [],
  });

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
  Map<String, dynamic> toJson() => _$EventToJson(this);
}
