import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import 'package:vika_lib/src/models/competition/uploaded_file/uploaded_file.dart';

part 'hidden_briefing.freezed.dart';
part 'hidden_briefing.g.dart';

/// Скрытая часть брифинга. Hive ID 10.
/// Содержимое QR вычисляется из id упражнения и в модели не хранится.
@freezed
class HiddenBriefingModel with _$HiddenBriefingModel {
  const HiddenBriefingModel._();

  static String qrPayload(int taskId) => 'h:$taskId';

  @HiveType(typeId: 10, adapterName: 'HiddenBriefingModelAdapter')
  const factory HiddenBriefingModel({
    @HiveField(0) @Default(null) String? text,
    @HiveField(1) @Default([]) List<UploadedFileModel> images,
    @HiveField(2) @Default([]) List<UploadedFileModel> audios,
  }) = _HiddenBriefingModel;

  factory HiddenBriefingModel.fromJson(Map<String, dynamic> json) => _$HiddenBriefingModelFromJson(json);
}
