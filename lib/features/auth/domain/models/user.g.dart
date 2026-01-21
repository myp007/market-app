// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: json['id'] as String,
  username: json['username'] as String,
  email: json['email'] as String?,
  publicKey: json['publicKey'] as String?,
  walletAddress: json['walletAddress'] as String?,
  usdcAccount: json['usdcAccount'] as String?,
  isAuthorized: json['isAuthorized'] as bool? ?? false,
  hasClaimedUsdc: json['hasClaimedUsdc'] as bool? ?? false,
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'email': instance.email,
  'publicKey': instance.publicKey,
  'walletAddress': instance.walletAddress,
  'usdcAccount': instance.usdcAccount,
  'isAuthorized': instance.isAuthorized,
  'hasClaimedUsdc': instance.hasClaimedUsdc,
  'createdAt': instance.createdAt,
};
