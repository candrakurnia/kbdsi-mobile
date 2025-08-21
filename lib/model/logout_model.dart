import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'logout_model.g.dart';

LogoutModel logoutModelFromJson(String str) => LogoutModel.fromJson(json.decode(str));

String logoutModelToJson(LogoutModel data) => json.encode(data.toJson());
@JsonSerializable()
class LogoutModel {
    @JsonKey(name: "success")
    bool success;
    @JsonKey(name: "data")
    Data? data;

    LogoutModel({
        required this.success,
        this.data,
    });

    factory LogoutModel.fromJson(Map<String, dynamic> json) => _$LogoutModelFromJson(json);

    Map<String, dynamic> toJson() => _$LogoutModelToJson(this);
}

@JsonSerializable()
class Data {
    Data();

    factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

    Map<String, dynamic> toJson() => _$DataToJson(this);
}
