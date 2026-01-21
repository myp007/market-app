import 'package:json_annotation/json_annotation.dart';

part 'market.g.dart';

@JsonSerializable()
class MarketOption {
  final String name; // Check if API returns 'name' or something else inside 'outcomes'
  final double? price; // implied probability
  
  // H5 Outcomes likely have: name, price, index, etc.
  // Assuming basic structure for now, will refine if API differs.
  MarketOption({
    required this.name,
    this.price,
  });

  factory MarketOption.fromJson(Map<String, dynamic> json) => _$MarketOptionFromJson(json);
  Map<String, dynamic> toJson() => _$MarketOptionToJson(this);
}

@JsonSerializable()
class Market {
  @JsonKey(name: 'marketId')
  final int id;
  
  @JsonKey(name: 'pdaAddress')
  final String? pdaAddress;

  final String title;
  
  final String? eventTitle;
  
  final String? description;
  
  @JsonKey(name: 'totalVolumeUsdc')
  final double volume;
  
  @JsonKey(name: 'outcomes')
  final List<MarketOption>? options;
  
  final int outcomeCount;
  
  final String? mainCategory;
  final String? subCategory;
  final String? status;

  Market({
    required this.id,
    this.pdaAddress,
    required this.title,
    this.eventTitle,
    this.description,
    required this.volume,
    this.options,
    required this.outcomeCount,
    this.mainCategory,
    this.subCategory,
    this.status,
  });

  bool get isBinary => outcomeCount == 2;

  factory Market.fromJson(Map<String, dynamic> json) => _$MarketFromJson(json);
  Map<String, dynamic> toJson() => _$MarketToJson(this);
}
