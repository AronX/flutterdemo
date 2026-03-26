// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remote_profile.dart';

RemoteProfile _$RemoteProfileFromJson(Map<String, dynamic> json) =>
    RemoteProfile(
      name: json['name'] as String,
      email: json['email'] as String,
      website: json['website'] as String,
      company: CompanyInfo.fromJson(json['company'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RemoteProfileToJson(RemoteProfile instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'website': instance.website,
      'company': instance.company.toJson(),
    };

CompanyInfo _$CompanyInfoFromJson(Map<String, dynamic> json) => CompanyInfo(
  name: json['name'] as String,
  catchPhrase: json['catchPhrase'] as String,
);

Map<String, dynamic> _$CompanyInfoToJson(CompanyInfo instance) =>
    <String, dynamic>{
      'name': instance.name,
      'catchPhrase': instance.catchPhrase,
    };
