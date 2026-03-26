import 'package:json_annotation/json_annotation.dart';

part 'remote_profile.g.dart';

@JsonSerializable()
class RemoteProfile {
  const RemoteProfile({
    required this.name,
    required this.email,
    required this.website,
    required this.company,
  });

  factory RemoteProfile.fromJson(Map<String, dynamic> json) =>
      _$RemoteProfileFromJson(json);

  final String name;
  final String email;
  final String website;
  final CompanyInfo company;

  Map<String, dynamic> toJson() => _$RemoteProfileToJson(this);
}

@JsonSerializable()
class CompanyInfo {
  const CompanyInfo({required this.name, required this.catchPhrase});

  factory CompanyInfo.fromJson(Map<String, dynamic> json) =>
      _$CompanyInfoFromJson(json);

  final String name;
  final String catchPhrase;

  Map<String, dynamic> toJson() => _$CompanyInfoToJson(this);
}
