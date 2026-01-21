import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  final String id;
  final String username;
  final String? email;
  final String? publicKey;
  final String? walletAddress;
  final String? usdcAccount;
  final bool isAuthorized;
  final bool hasClaimedUsdc;
  final String createdAt;

  User({
    required this.id,
    required this.username,
    this.email,
    this.publicKey,
    this.walletAddress,
    this.usdcAccount,
    this.isAuthorized = false,
    this.hasClaimedUsdc = false,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
