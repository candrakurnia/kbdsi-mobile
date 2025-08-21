
import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'login_model.g.dart';

LoginModel loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());
@JsonSerializable()
class LoginModel {
    @JsonKey(name: "success")
    bool success;
    @JsonKey(name: "data")
    Data? data;
    @JsonKey(name: "error")
    ErrorResponse? error;

    LoginModel({
        required this.success,
        this.data,
        this.error,
    });

    factory LoginModel.fromJson(Map<String, dynamic> json) => _$LoginModelFromJson(json);

    Map<String, dynamic> toJson() => _$LoginModelToJson(this);
}

@JsonSerializable()
class Data {
    @JsonKey(name: "tokenType")
    String tokenType;
    @JsonKey(name: "accessToken")
    String accessToken;
    @JsonKey(name: "expiresIn")
    int expiresIn;
    @JsonKey(name: "refreshToken")
    String refreshToken;
    @JsonKey(name: "roles")
    List<String>? roles;
    @JsonKey(name: "permissions")
    List<String>? permissions;
    @JsonKey(name: "profile")
    Profile? profile;

    Data({
        required this.tokenType,
        required this.accessToken,
        required this.expiresIn,
        required this.refreshToken,
        this.roles,
        this.permissions,
        this.profile,
    });

    factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

    Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class ErrorResponse {
  @JsonKey(name: "code")
  String code;

  @JsonKey(name: "message")
  String message;

  ErrorResponse({
    required this.code,
    required this.message,
  });

  factory ErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ErrorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorResponseToJson(this);
}

@JsonSerializable()
class Profile {
    @JsonKey(name: "fullName")
    String fullName;
    @JsonKey(name: "email")
    String email;

    Profile({
        required this.fullName,
        required this.email,
    });

    factory Profile.fromJson(Map<String, dynamic> json) => _$ProfileFromJson(json);

    Map<String, dynamic> toJson() => _$ProfileToJson(this);
}
