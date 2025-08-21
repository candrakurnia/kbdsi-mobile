

import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'refresh_token_model.g.dart';

RefreshTokenModel refreshTokenModelFromJson(String str) => RefreshTokenModel.fromJson(json.decode(str));

String refreshTokenModelToJson(RefreshTokenModel data) => json.encode(data.toJson());

@JsonSerializable()
class RefreshTokenModel {
    @JsonKey(name: "success")
    bool? success;
    @JsonKey(name: "data")
    Data? data;

    RefreshTokenModel({
        this.success,
        this.data,
    });

    factory RefreshTokenModel.fromJson(Map<String, dynamic> json) => _$RefreshTokenModelFromJson(json);

    Map<String, dynamic> toJson() => _$RefreshTokenModelToJson(this);
}

@JsonSerializable()
class Data {
    @JsonKey(name: "tokenType")
    String? tokenType;
    @JsonKey(name: "accessToken")
    String? accessToken;
    @JsonKey(name: "expiresIn")
    int? expiresIn;
    @JsonKey(name: "refreshToken")
    String? refreshToken;

    Data({
        this.tokenType,
        this.accessToken,
        this.expiresIn,
        this.refreshToken,
    });

    factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

    Map<String, dynamic> toJson() => _$DataToJson(this);
}
