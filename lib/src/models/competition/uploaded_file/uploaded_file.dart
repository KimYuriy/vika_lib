import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'uploaded_file.freezed.dart';
part 'uploaded_file.g.dart';

/// Модель медиафайла. Hive ID 6.
/// Байты лежат в файле по [relativePath]. [legacyContent] читает старые боксы и архивы, где содержимое хранилось строкой base64.
@freezed
class UploadedFileModel with _$UploadedFileModel {
  const factory UploadedFileModel({
    required int id,
    required String name,
    @JsonKey(name: 'stringifiedUint8ListFile') @Default('') String legacyContent,
    @Default('') String relativePath,
  }) = _UploadedFileModel;

  factory UploadedFileModel.fromJson(Map<String, dynamic> json) => _$UploadedFileModelFromJson(json);
}

/// Адаптер читает старые записи из трёх полей и новые из четырёх.
class UploadedFileModelAdapter extends TypeAdapter<UploadedFileModel> {
  @override
  final int typeId = 6;

  @override
  UploadedFileModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UploadedFileModel(
      id: fields[0] as int,
      name: fields[1] as String,
      legacyContent: fields[2] as String? ?? '',
      relativePath: fields[3] as String? ?? '',
    );
  }

  @override
  void write(BinaryWriter writer, UploadedFileModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.legacyContent)
      ..writeByte(3)
      ..write(obj.relativePath);
  }
}
