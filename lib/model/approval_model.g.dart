// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approval_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApprovalModel _$ApprovalModelFromJson(Map<String, dynamic> json) =>
    ApprovalModel(
      success: json['success'] as bool?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ApprovalModelToJson(ApprovalModel instance) =>
    <String, dynamic>{'success': instance.success, 'data': instance.data};

Datum _$DatumFromJson(Map<String, dynamic> json) => Datum(
  status: json['status'] as String?,
  nameUser: json['nameUser'] as String?,
  description: json['description'] as String?,
  applyTime: json['applyTime'] == null
      ? null
      : DateTime.parse(json['applyTime'] as String),
  department: json['department'] as String?,
);

Map<String, dynamic> _$DatumToJson(Datum instance) => <String, dynamic>{
  'status': instance.status,
  'nameUser': instance.nameUser,
  'description': instance.description,
  'applyTime': instance.applyTime?.toIso8601String(),
  'department': instance.department,
};
