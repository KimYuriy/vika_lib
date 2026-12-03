import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:test/test.dart';
import 'package:vika_lib/src/models/competition/competition.dart';
import 'package:vika_lib/src/models/competition/hidden_briefing/hidden_briefing.dart';
import 'package:vika_lib/src/models/competition/task/task.dart';
import 'package:vika_lib/src/models/competition/team_class/team_class.dart';
import 'package:vika_lib/src/models/competition/uploaded_file/uploaded_file.dart';
import 'package:vika_lib/src/storage/competition_media_store.dart';

void main() {
  late Directory root;
  late CompetitionMediaStore store;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vika_media_');
    store = CompetitionMediaStore(root);
  });

  tearDown(() async {
    if (await root.exists()) {
      await root.delete(recursive: true);
    }
  });

  test('save writes bytes and reads them back by relative path', () async {
    final saved = await store.save(
      competitionId: 42,
      fileId: 17,
      name: 'photo.jpg',
      bytes: utf8.encode('image'),
    );

    expect(saved.relativePath, '42/media/17.jpg');
    expect(saved.legacyContent, isEmpty);
    expect(store.readSync(saved), utf8.encode('image'));
    expect(store.isAllowedPath(saved.relativePath, 42), isTrue);
    expect(store.isAllowedPath('../17.jpg', 42), isFalse);
  });

  test('legacy base64 is written to a file once', () async {
    final competition = CompetitionModel(
      id: 7,
      name: 'Кубок',
      teamClasses: [
        TeamClassModel(
          id: 1,
          name: 'А',
          accessCode: '111111',
          tasks: [
            TaskModel(
              id: 3,
              images: [
                UploadedFileModel(
                  id: 9,
                  name: 'shot.png',
                  legacyContent: base64Encode(utf8.encode('png')),
                ),
              ],
              hiddenBriefing: HiddenBriefingModel(
                audios: [
                  UploadedFileModel(
                    id: 10,
                    name: 'voice.mp3',
                    legacyContent: base64Encode(utf8.encode('mp3')),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );

    final migrated = await store.materializeCompetition(competition);
    final image = migrated.teamClasses.single.tasks.single.images.single;
    final audio = migrated.teamClasses.single.tasks.single.hiddenBriefing!.audios.single;

    expect(image.relativePath, '7/media/9.png');
    expect(image.legacyContent, isEmpty);
    expect(store.readSync(image), utf8.encode('png'));
    expect(audio.relativePath, '7/media/10.mp3');
    expect(store.readSync(audio), utf8.encode('mp3'));
  });

  test('zip export and import keep media bytes', () async {
    final image = await store.save(
      competitionId: 5,
      fileId: 2,
      name: 'map.jpg',
      bytes: utf8.encode('map'),
    );
    final competition = CompetitionModel(
      id: 5,
      name: 'Ночь',
      teamClasses: [
        TeamClassModel(
          id: 1,
          name: 'Б',
          accessCode: '222222',
          tasks: [TaskModel(id: 4, images: [image])],
        ),
      ],
    );

    final archive = await store.exportCompetition(competition);
    await store.deleteCompetition(5);
    final imported = await store.importCompetition(archive);

    expect(imported.name, 'Ночь');
    expect(store.readSync(imported.teamClasses.single.tasks.single.images.single), utf8.encode('map'));
  });

  test('old gzip import writes legacy bytes to files', () async {
    final competition = CompetitionModel(
      id: 8,
      name: 'Архив',
      teamClasses: [
        TeamClassModel(
          id: 1,
          name: 'А',
          accessCode: '111111',
          tasks: [
            TaskModel(
              id: 3,
              images: [
                UploadedFileModel(
                  id: 4,
                  name: 'old.jpg',
                  legacyContent: base64Encode(utf8.encode('old')),
                ),
              ],
            ),
          ],
        ),
      ],
    );
    final gzipBytes = Uint8List.fromList(gzip.encode(utf8.encode(jsonEncode(competition.toJson()))));
    final imported = await store.importCompetition(gzipBytes);
    expect(store.readSync(imported.teamClasses.single.tasks.single.images.single), utf8.encode('old'));
  });

  test('empty media archive unpacks', () async {
    final competition = CompetitionModel(id: 1, name: 'Пусто');
    final archive = await store.exportMedia(competition);
    await store.unpack(archive);
  });

  test('upload set must match model paths', () async {
    final image = UploadedFileModel(id: 2, name: 'map.jpg', relativePath: '5/media/2.jpg');
    final competition = CompetitionModel(
      id: 5,
      teamClasses: [
        TeamClassModel(
          id: 1,
          name: 'Б',
          accessCode: '222222',
          tasks: [TaskModel(id: 4, images: [image])],
        ),
      ],
    );

    expect(
      () => store.validateUpload(competition, {'5/media/2.jpg': utf8.encode('map')}),
      returnsNormally,
    );
    expect(
      () => store.validateUpload(competition, {'5/media/9.jpg': utf8.encode('map')}),
      throwsFormatException,
    );
  });
}
