import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:vika_lib/src/models/competition/competition.dart';
import 'package:vika_lib/src/models/competition_min/competition_min.dart';
import 'package:vika_lib/src/storage/competition_media_store.dart';

/// Класс для взаимодействия с сервером
class NetworkService {
  NetworkService({String baseUrl = 'http://188.120.243.135:9090'})
      : _dio = Dio(BaseOptions(baseUrl: baseUrl));

  final Dio _dio;

  /// Заливает соревнование и его медиа одним запросом.
  Future<void> uploadCompetition({
    required CompetitionModel competition,
    required CompetitionMediaStore media,
  }) async {
    try {
      final stored = media.stripLegacy(competition);
      final form = FormData();
      form.fields.add(MapEntry('competition', jsonEncode(stored.toJson())));
      for (final file in media.collect(stored)) {
        form.files.add(MapEntry(
          file.relativePath,
          await MultipartFile.fromFile(
            media.absolutePath(file),
            filename: file.name,
          ),
        ));
      }
      await _dio.post('/competitions', data: form);
    } catch (e) {
      throw Exception('Ошибка отправки соревнований: $e');
    }
  }

  /// Список соревнований на сервере.
  Future<List<CompetitionMinModel>> getAllCompetitions() async {
    try {
      final response = await _dio.get('/competitions');
      final List data = response.data as List;
      return data.map((json) => CompetitionMinModel.fromJson(Map<String, dynamic>.from(json as Map))).toList();
    } catch (e) {
      throw Exception('Ошибка выполнения запроса: $e');
    }
  }

  /// Скачивает соревнование и распаковывает его медиа в [media].
  Future<CompetitionModel> downloadCompetition({
    required int id,
    required CompetitionMediaStore media,
  }) async {
    try {
      final response = await _dio.get('/competitions/$id');
      final competition = CompetitionModel.fromJson(Map<String, dynamic>.from(response.data as Map));
      final archive = await _dio.get<List<int>>(
        '/competitions/$id/media',
        options: Options(responseType: ResponseType.bytes),
      );
      await media.deleteCompetition(id);
      await media.unpack(Uint8List.fromList(archive.data ?? []));
      return competition;
    } catch (e) {
      throw Exception('Ошибка скачивания соревнования: $e');
    }
  }

  /// Удаляет соревнование и его медиа с сервера.
  Future<void> deleteCompetition({required int id}) async {
    try {
      await _dio.delete('/competitions/$id');
    } catch (e) {
      throw Exception('Ошибка удаления соревнования: $e');
    }
  }

  /// Удаляет все соревнования и медиа с сервера.
  Future<void> deleteAllCompetitions() async {
    try {
      await _dio.delete('/competitions');
    } catch (e) {
      throw Exception('Ошибка удаления всех соревнований');
    }
  }

  /// Проверяет, есть ли соревнование на сервере.
  Future<bool> isCompetitionSaved({required int id}) async {
    try {
      final allCompetitions = await getAllCompetitions();
      return allCompetitions.any((competition) => competition.id == id);
    } catch (e) {
      throw Exception('Ошибка выполнения запроса: $e');
    }
  }
}
