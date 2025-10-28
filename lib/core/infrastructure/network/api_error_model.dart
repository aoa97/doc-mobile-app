import 'package:json_annotation/json_annotation.dart';

part 'api_error_model.g.dart';

@JsonSerializable()
class ApiErrorModel {
  final String? message;
  final int? code;

  ApiErrorModel({
    required this.message,
    this.code,
  });

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) => _$ApiErrorModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorModelToJson(this);
}

@JsonSerializable()
class MultiApiErrorModel extends ApiErrorModel {
  @JsonKey(name: 'data')
  final Map<String, List<String>>? errors;

  MultiApiErrorModel({
    required this.errors,
    required super.message,
    super.code,
  });

  factory MultiApiErrorModel.fromJson(Map<String, dynamic> json) => _$MultiApiErrorModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$MultiApiErrorModelToJson(this);
}
