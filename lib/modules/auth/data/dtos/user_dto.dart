import 'package:json_annotation/json_annotation.dart';

part 'user_dto.g.dart';

@JsonSerializable()
class UserDto {
  String? token;
  @JsonKey(name: 'username')
  String? userName;

  UserDto({this.token, this.userName});

  factory UserDto.fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);
}
