// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'uploaded_file.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UploadedFileModelImpl _$$UploadedFileModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UploadedFileModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      legacyContent: json['stringifiedUint8ListFile'] as String? ?? '',
      relativePath: json['relativePath'] as String? ?? '',
    );

Map<String, dynamic> _$$UploadedFileModelImplToJson(
        _$UploadedFileModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'stringifiedUint8ListFile': instance.legacyContent,
      'relativePath': instance.relativePath,
    };
