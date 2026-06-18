// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthUserModel _$AuthUserModelFromJson(Map<String, dynamic> json) =>
    AuthUserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      displayName: json['display_name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      avatarThumbnailUrl: json['avatar_thumbnail_url'] as String?,
      authProvider: json['auth_provider'] as String?,
      role: json['role'] as String?,
      createdAt: json['created_at'] as String?,
      isVerified: json['is_verified'] as bool?,
      bio: json['bio'] as String?,
      homeWardNo: json['home_ward_no'] as String?,
      preferredWards:
          (json['preferred_wards'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      publicProfileEnabled: json['public_profile_enabled'] as bool?,
      operationalRoleLabel: json['operational_role_label'] as String?,
    );

Map<String, dynamic> _$AuthUserModelToJson(AuthUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'display_name': instance.displayName,
      'avatar_url': instance.avatarUrl,
      'avatar_thumbnail_url': instance.avatarThumbnailUrl,
      'auth_provider': instance.authProvider,
      'role': instance.role,
      'created_at': instance.createdAt,
      'is_verified': instance.isVerified,
      'bio': instance.bio,
      'home_ward_no': instance.homeWardNo,
      'preferred_wards': instance.preferredWards,
      'public_profile_enabled': instance.publicProfileEnabled,
      'operational_role_label': instance.operationalRoleLabel,
    };

AuthTokenResponse _$AuthTokenResponseFromJson(Map<String, dynamic> json) =>
    AuthTokenResponse(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String?,
      tokenType: json['token_type'] as String?,
      user: json['user'] == null
          ? null
          : AuthUserModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthTokenResponseToJson(AuthTokenResponse instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'refresh_token': instance.refreshToken,
      'token_type': instance.tokenType,
      'user': instance.user,
    };

RefreshTokenResponse _$RefreshTokenResponseFromJson(
  Map<String, dynamic> json,
) => RefreshTokenResponse(
  accessToken: json['access_token'] as String,
  tokenType: json['token_type'] as String?,
);

Map<String, dynamic> _$RefreshTokenResponseToJson(
  RefreshTokenResponse instance,
) => <String, dynamic>{
  'access_token': instance.accessToken,
  'token_type': instance.tokenType,
};
