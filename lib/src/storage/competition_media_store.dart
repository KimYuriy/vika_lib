import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:path/path.dart' as p;
import 'package:vika_lib/src/models/competition/competition.dart';
import 'package:vika_lib/src/models/competition/hidden_briefing/hidden_briefing.dart';
import 'package:vika_lib/src/models/competition/task/task.dart';
import 'package:vika_lib/src/models/competition/team_class/team_class.dart';
import 'package:vika_lib/src/models/competition/uploaded_file/uploaded_file.dart';

/// Файлы соревнования на диске. [relativePath] считается от [root].
class CompetitionMediaStore {
  CompetitionMediaStore(this.root);

  final Directory root;

  static const competitionJsonName = 'competition.json';

  static CompetitionMediaStore? _instance;

  static CompetitionMediaStore get instance {
    final value = _instance;
    if (value == null) {
      throw StateError('CompetitionMediaStore не инициализирован');
    }
    return value;
  }

  static set instance(CompetitionMediaStore value) => _instance = value;

  Future<UploadedFileModel> save({
    required int competitionId,
    required int fileId,
    required String name,
    required Uint8List bytes,
  }) async {
    final relativePath = relativePathFor(competitionId: competitionId, fileId: fileId, name: name);
    await writeRelative(relativePath, bytes);
    return UploadedFileModel(id: fileId, name: name, relativePath: relativePath);
  }

  String relativePathFor({
    required int competitionId,
    required int fileId,
    required String name,
  }) {
    final extension = _safeExtension(name);
    return '$competitionId/media/$fileId$extension';
  }

  bool isAllowedPath(String relativePath, int competitionId) {
    final normalized = _normalize(relativePath);
    if (normalized.contains('..') || normalized.startsWith('/')) {
      return false;
    }
    return RegExp('^$competitionId/media/[0-9]+(\\.[A-Za-z0-9]+)?\$').hasMatch(normalized);
  }

  String absolutePath(UploadedFileModel file) => absolutePathFromRelative(file.relativePath);

  String absolutePathFromRelative(String relativePath) {
    final normalized = _normalize(relativePath);
    if (normalized.contains('..') || normalized.startsWith('/')) {
      throw ArgumentError('Небезопасный путь: $relativePath');
    }
    final absolute = p.normalize(p.join(root.path, p.joinAll(normalized.split('/'))));
    final rootPath = p.normalize(root.path);
    if (absolute != rootPath && !p.isWithin(rootPath, absolute)) {
      throw ArgumentError('Небезопасный путь: $relativePath');
    }
    return absolute;
  }

  Uint8List readSync(UploadedFileModel file) => File(absolutePath(file)).readAsBytesSync();

  Future<Uint8List> read(UploadedFileModel file) => File(absolutePath(file)).readAsBytes();

  Future<void> writeRelative(String relativePath, Uint8List bytes) async {
    final file = File(absolutePathFromRelative(relativePath));
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes, flush: true);
  }

  Future<void> deleteFile(UploadedFileModel file) async {
    if (file.relativePath.isEmpty) {
      return;
    }
    final stored = File(absolutePath(file));
    if (await stored.exists()) {
      await stored.delete();
    }
  }

  Future<void> deleteTaskFiles(TaskModel task) async {
    for (final file in _filesOf(task)) {
      await deleteFile(file);
    }
  }

  Future<void> deleteCompetition(int competitionId) async {
    final directory = Directory(p.join(root.path, '$competitionId'));
    if (await directory.exists()) {
      await directory.delete(recursive: true);
    }
  }

  Future<void> deleteAll() async {
    if (!await root.exists()) {
      return;
    }
    await for (final entity in root.list()) {
      await entity.delete(recursive: true);
    }
  }

  List<UploadedFileModel> collect(CompetitionModel competition) {
    final files = <UploadedFileModel>[];
    for (final teamClass in competition.teamClasses) {
      for (final task in teamClass.tasks) {
        files.addAll(_filesOf(task));
      }
    }
    return files;
  }

  Future<TaskModel> materializeTask(TaskModel task, {required int competitionId}) async {
    final images = await _materializeFiles(competitionId: competitionId, files: task.images);
    final audios = await _materializeFiles(competitionId: competitionId, files: task.audios);
    final hidden = task.hiddenBriefing;
    HiddenBriefingModel? materializedHidden;
    if (hidden != null) {
      materializedHidden = hidden.copyWith(
        images: await _materializeFiles(competitionId: competitionId, files: hidden.images),
        audios: await _materializeFiles(competitionId: competitionId, files: hidden.audios),
      );
    }
    return task.copyWith(images: images, audios: audios, hiddenBriefing: materializedHidden);
  }

  Future<CompetitionModel> materializeCompetition(CompetitionModel competition) async {
    final teamClasses = <TeamClassModel>[];
    for (final teamClass in competition.teamClasses) {
      final tasks = <TaskModel>[];
      for (final task in teamClass.tasks) {
        tasks.add(await materializeTask(task, competitionId: competition.id));
      }
      teamClasses.add(teamClass.copyWith(tasks: tasks));
    }
    return competition.copyWith(teamClasses: teamClasses);
  }

  CompetitionModel stripLegacy(CompetitionModel competition) {
    return competition.copyWith(
      teamClasses: competition.teamClasses.map((teamClass) {
        return teamClass.copyWith(tasks: teamClass.tasks.map(_stripTask).toList());
      }).toList(),
    );
  }

  void validateUpload(CompetitionModel competition, Map<String, Uint8List> files) {
    final expected = collect(competition);
    final expectedPaths = expected.map((file) => _normalize(file.relativePath)).toSet();
    final receivedPaths = files.keys.map(_normalize).toSet();
    if (expectedPaths.length != expected.length) {
      throw FormatException('Повторяющийся путь медиафайла');
    }
    if (!expectedPaths.containsAll(receivedPaths) || !receivedPaths.containsAll(expectedPaths)) {
      throw FormatException('Набор файлов не совпадает с моделью соревнования');
    }
    for (final file in expected) {
      final path = _normalize(file.relativePath);
      if (!isAllowedPath(path, competition.id) || !_pathMatchesFile(path, competition.id, file.id)) {
        throw FormatException('Недопустимый путь медиафайла: $path');
      }
    }
  }

  Future<void> writeUploaded(Map<String, Uint8List> files) async {
    for (final entry in files.entries) {
      await writeRelative(_normalize(entry.key), entry.value);
    }
  }

  Future<void> deleteUnlisted(CompetitionModel competition) async {
    final directory = Directory(p.join(root.path, '${competition.id}'));
    if (!await directory.exists()) {
      return;
    }
    final keep = collect(competition).map((file) => p.normalize(absolutePath(file))).toSet();
    await for (final entity in directory.list(recursive: true)) {
      if (entity is! File) {
        continue;
      }
      if (!keep.contains(p.normalize(entity.path))) {
        await entity.delete();
      }
    }
  }

  Future<Uint8List> exportCompetition(CompetitionModel competition) async {
    final archive = Archive();
    final jsonBytes = utf8.encode(jsonEncode(stripLegacy(competition).toJson()));
    archive.addFile(ArchiveFile(competitionJsonName, jsonBytes.length, jsonBytes));
    for (final file in collect(competition)) {
      final bytes = await read(file);
      final name = _normalize(file.relativePath);
      archive.addFile(ArchiveFile(name, bytes.length, bytes));
    }
    return _encodeZip(archive);
  }

  Future<Uint8List> exportMedia(CompetitionModel competition) async {
    final archive = Archive();
    for (final file in collect(competition)) {
      final bytes = await read(file);
      final name = _normalize(file.relativePath);
      archive.addFile(ArchiveFile(name, bytes.length, bytes));
    }
    return _encodeZip(archive);
  }

  Future<void> unpack(Uint8List bytes) async {
    if (bytes.isEmpty) {
      return;
    }
    final archive = ZipDecoder().decodeBytes(bytes);
    for (final file in archive) {
      if (!file.isFile) {
        continue;
      }
      final name = _normalize(file.name);
      if (name == competitionJsonName) {
        continue;
      }
      final competitionId = int.tryParse(name.split('/').first);
      if (competitionId == null || !isAllowedPath(name, competitionId)) {
        throw FormatException('Недопустимый путь в архиве: $name');
      }
      await writeRelative(name, Uint8List.fromList(file.content));
    }
  }

  Future<CompetitionModel> importCompetition(Uint8List bytes) async {
    if (bytes.length >= 2 && bytes[0] == 0x50 && bytes[1] == 0x4b) {
      return _importZip(bytes);
    }
    if (bytes.length >= 2 && bytes[0] == 0x1f && bytes[1] == 0x8b) {
      final decoded = gzip.decode(bytes);
      final competition = CompetitionModel.fromJson(jsonDecode(utf8.decode(decoded)) as Map<String, dynamic>);
      return materializeCompetition(competition);
    }
    throw FormatException('Неизвестный формат файла соревнования');
  }

  Future<List<UploadedFileModel>> _materializeFiles({
    required int competitionId,
    required List<UploadedFileModel> files,
  }) async {
    final result = <UploadedFileModel>[];
    for (final file in files) {
      if (file.relativePath.isNotEmpty || file.legacyContent.isEmpty) {
        result.add(file);
        continue;
      }
      result.add(await save(
        competitionId: competitionId,
        fileId: file.id,
        name: file.name,
        bytes: base64Decode(file.legacyContent),
      ));
    }
    return result;
  }

  Future<CompetitionModel> _importZip(Uint8List bytes) async {
    final archive = ZipDecoder().decodeBytes(bytes);
    ArchiveFile? jsonFile;
    for (final file in archive) {
      if (file.isFile && _normalize(file.name) == competitionJsonName) {
        jsonFile = file;
        break;
      }
    }
    if (jsonFile == null) {
      throw FormatException('В архиве нет competition.json');
    }
    final competition = CompetitionModel.fromJson(
      jsonDecode(utf8.decode(jsonFile.content)) as Map<String, dynamic>,
    );
    await deleteCompetition(competition.id);
    await unpack(bytes);
    return materializeCompetition(competition);
  }

  TaskModel _stripTask(TaskModel task) {
    final hidden = task.hiddenBriefing;
    return task.copyWith(
      images: task.images.map(_stripFile).toList(),
      audios: task.audios.map(_stripFile).toList(),
      hiddenBriefing: hidden == null
          ? null
          : hidden.copyWith(
              images: hidden.images.map(_stripFile).toList(),
              audios: hidden.audios.map(_stripFile).toList(),
            ),
    );
  }

  UploadedFileModel _stripFile(UploadedFileModel file) => file.copyWith(legacyContent: '');

  List<UploadedFileModel> _filesOf(TaskModel task) {
    final hidden = task.hiddenBriefing;
    return [
      ...task.images,
      ...task.audios,
      ...?hidden?.images,
      ...?hidden?.audios,
    ];
  }

  bool _pathMatchesFile(String relativePath, int competitionId, int fileId) {
    return RegExp('^$competitionId/media/$fileId(\\.[A-Za-z0-9]+)?\$').hasMatch(relativePath);
  }

  String _safeExtension(String name) {
    final extension = p.extension(name);
    if (RegExp(r'^\.[A-Za-z0-9]+$').hasMatch(extension)) {
      return extension;
    }
    return '';
  }

  String _normalize(String relativePath) => relativePath.replaceAll('\\', '/');

  Uint8List _encodeZip(Archive archive) => Uint8List.fromList(ZipEncoder().encode(archive));
}
