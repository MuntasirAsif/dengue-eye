import 'package:json_annotation/json_annotation.dart';

part 'auth_user_model.g.dart';

@JsonSerializable()
class AuthUserModel {
  @JsonKey(name: 'id')
  final String id;

  @JsonKey(name: 'email')
  final String email;

  @JsonKey(name: 'display_name')
  final String displayName;

  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;

  @JsonKey(name: 'avatar_thumbnail_url')
  final String? avatarThumbnailUrl;

  @JsonKey(name: 'auth_provider')
  final String? authProvider;

  @JsonKey(name: 'role')
  final String? role;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'is_verified')
  final bool? isVerified;

  @JsonKey(name: 'bio')
  final String? bio;

  @JsonKey(name: 'home_ward_no')
  final String? homeWardNo;

  @JsonKey(name: 'preferred_wards')
  final List<String> preferredWards;

  @JsonKey(name: 'public_profile_enabled')
  final bool? publicProfileEnabled;

  @JsonKey(name: 'operational_role_label')
  final String? operationalRoleLabel;

  AuthUserModel({
    required this.id,
    required this.email,
    required this.displayName,
    this.avatarUrl,
    this.avatarThumbnailUrl,
    this.authProvider,
    this.role,
    this.createdAt,
    this.isVerified,
    this.bio,
    this.homeWardNo,
    this.preferredWards = const [],
    this.publicProfileEnabled,
    this.operationalRoleLabel,
  });

  factory AuthUserModel.fromJson(Map<String, dynamic> json) =>
      _$AuthUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$AuthUserModelToJson(this);
}

@JsonSerializable()
class AuthTokenResponse {
  @JsonKey(name: 'access_token')
  final String accessToken;

  @JsonKey(name: 'refresh_token')
  final String? refreshToken;

  @JsonKey(name: 'token_type')
  final String? tokenType;

  @JsonKey(name: 'user')
  final AuthUserModel? user;

  AuthTokenResponse({
    required this.accessToken,
    this.refreshToken,
    this.tokenType,
    this.user,
  });

  factory AuthTokenResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthTokenResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AuthTokenResponseToJson(this);
}

@JsonSerializable()
class RefreshTokenResponse {
  @JsonKey(name: 'access_token')
  final String accessToken;

  @JsonKey(name: 'token_type')
  final String? tokenType;

  RefreshTokenResponse({required this.accessToken, this.tokenType});

  factory RefreshTokenResponse.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RefreshTokenResponseToJson(this);
}
