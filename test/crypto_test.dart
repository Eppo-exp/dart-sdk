import 'package:eppo/src/crypto.dart';
import 'package:test/test.dart';

void main() {
  group('decodeStringMap', () {
    test('decodes both keys and values from base64', () {
      final decoded = decodeStringMap({
        encodeBase64('holdoutKey'): encodeBase64('activeHoldout'),
        encodeBase64('holdoutVariation'): encodeBase64('all_shipped'),
      });

      expect(
        decoded,
        equals({
          'holdoutKey': 'activeHoldout',
          'holdoutVariation': 'all_shipped',
        }),
      );
    });

    test('leaves key unchanged when base64 decodes to invalid UTF-8', () {
      // 'key1' is valid base64, so it survives only because its decoded bytes
      // are not valid UTF-8.
      final decoded = decodeStringMap({
        'key1': encodeBase64('value1'),
      });

      expect(decoded, equals({'key1': 'value1'}));
    });

    test('leaves plaintext keys unchanged when not valid base64', () {
      final decoded = decodeStringMap({
        'my key!': encodeBase64('value1'),
      });

      expect(decoded, equals({'my key!': 'value1'}));
    });

    test('returns empty map for empty input', () {
      expect(decodeStringMap({}), isEmpty);
    });
  });
}
