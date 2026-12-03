// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hidden_briefing.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HiddenBriefingModelAdapter
    extends TypeAdapter<_$HiddenBriefingModelImpl> {
  @override
  final int typeId = 10;

  @override
  _$HiddenBriefingModelImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$HiddenBriefingModelImpl(
      text: fields[0] as String?,
      images: (fields[1] as List).cast<UploadedFileModel>(),
      audios: (fields[2] as List).cast<UploadedFileModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, _$HiddenBriefingModelImpl obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.text)
      ..writeByte(1)
      ..write(obj.images)
      ..writeByte(2)
      ..write(obj.audios);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiddenBriefingModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HiddenBriefingModelImpl _$$HiddenBriefingModelImplFromJson(
        Map<String, dynamic> json) =>
    _$HiddenBriefingModelImpl(
      text: json['text'] as String? ?? null,
      images: (json['images'] as List<dynamic>?)
              ?.map(
                  (e) => UploadedFileModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      audios: (json['audios'] as List<dynamic>?)
              ?.map(
                  (e) => UploadedFileModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$HiddenBriefingModelImplToJson(
        _$HiddenBriefingModelImpl instance) =>
    <String, dynamic>{
      'text': instance.text,
      'images': instance.images,
      'audios': instance.audios,
    };
