import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chess_game_app/core/services/clipboard_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ClipboardService', () {
    test('should copy text to clipboard', () async {
      const textToCopy = '1. e4 e5 2. Nf3';
      
      final List<MethodCall> log = <MethodCall>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (MethodCall methodCall) async {
        log.add(methodCall);
        if (methodCall.method == 'Clipboard.setData') {
          return null;
        }
        return null;
      });

      await ClipboardService.copy(textToCopy);

      expect(log, contains(predicate((MethodCall m) => 
        m.method == 'Clipboard.setData' && m.arguments['text'] == textToCopy
      )));
    });
  });
}