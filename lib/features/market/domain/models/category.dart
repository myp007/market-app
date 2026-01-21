import 'package:json_annotation/json_annotation.dart';

part 'category.g.dart';

@JsonSerializable()
class Category {
  final String id;
  final String name; // internal name, e.g. "league_of_legends"
  final String label; // display name, e.g. "League of Legends"
  final String? icon; // emoji or url
  final String? serverId; // ID used for API calls

  Category({
    required this.id,
    required this.name,
    required this.label,
    this.icon,
    this.serverId,
  });

  factory Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}
