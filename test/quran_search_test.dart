import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_mvp/services/quran_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('normalizeSearchText', () {
    test('ignores Arabic vowel marks and tatweel', () {
      expect(normalizeSearchText('الرَّحْمَٰن'), 'الرحمن');
      expect(normalizeSearchText('بِسْمِ اللَّهِ'), 'بسم الله');
    });

    test('normalizes common Arabic and Persian letter variants', () {
      expect(normalizeSearchText('إِیّاكَ كَریم'), 'ایاک کریم');
    });
  });

  group('QuranService', () {
    const assetChannel = MethodChannel('flutter/assets');

    setUp(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMessageHandler(assetChannel.name, (message) async {
        final key = utf8.decode(message!.buffer.asUint8List());
        if (key != 'assets/data/quran.json') return null;
        return const StringCodec().encodeMessage('''
          {"surahs":[
            {"number":1,"name":"فَاتِحَه","nameFa":"فاتحه","ayahs":[
              {"number":1,"text_ar":"بِاسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ","text_fa":"به نام خداوند بخشنده مهربان"}
            ]},
            {"number":2,"name":"بَقَرَه","nameFa":"بقره","ayahs":[
              {"number":1,"text_ar":"الْحَمْدُ لِلَّهِ","text_fa":"سپاس خدای را"}
            ]}
          ]}
        ''');
      });
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMessageHandler(assetChannel.name, null);
    });

    test('search finds surah names without requiring diacritics', () async {
      final results = await QuranService().searchSurahs('فاتحه');

      expect(results.map((surah) => surah.number), [1]);
    });

    test('search finds Arabic ayah text without diacritics', () async {
      final results = await QuranService().search('الرحمن');

      expect(results, hasLength(1));
      expect(results.single.ayah.number, 1);
    });

    test('search finds Persian translation text', () async {
      final results = await QuranService().search('خدای را');

      expect(results, hasLength(1));
      expect(results.single.surah.number, 2);
    });
  });
}
