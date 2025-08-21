import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

 part 'approval_model.g.dart';

ApprovalModel approvalModelFromJson(String str) => ApprovalModel.fromJson(json.decode(str));

String approvalModelToJson(ApprovalModel data) => json.encode(data.toJson());
@JsonSerializable()
class ApprovalModel {
    @JsonKey(name: "success")
    bool? success;
    @JsonKey(name: "data")
    List<Datum>? data;

    ApprovalModel({
        this.success,
        this.data,
    });

    factory ApprovalModel.fromJson(Map<String, dynamic> json) => _$ApprovalModelFromJson(json);

    Map<String, dynamic> toJson() => _$ApprovalModelToJson(this);
}

@JsonSerializable()
class Datum {
    @JsonKey(name: "status")
    String? status;
    @JsonKey(name: "nameUser")
    String? nameUser;
    @JsonKey(name: "description")
    String? description;
    @JsonKey(name: "applyTime")
    DateTime? applyTime;
    @JsonKey(name: "department")
    String? department;

    Datum({
        this.status,
        this.nameUser,
        this.description,
        this.applyTime,
        this.department
    });

    factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);

    Map<String, dynamic> toJson() => _$DatumToJson(this);
}

