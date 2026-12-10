import 'dart:async';

import 'package:flutter/services.dart';

import 'package:flutter_test/flutter_test.dart';

import 'package:livekit_client/src/widgets/video_track_renderer_native.dart';

void main() {
  test('a camera control the capturer does not have is not an uncaught error', () async {
    final uncaught = <Object>[];
    await runZonedGuarded(() async {
      runCameraGesture(
        'focus',
        () async => throw PlatformException(
          code: 'setFocusMode',
          message: 'setFocusMode(): [FocusMode] Video capturer not compatible',
        ),
      );
      runCameraGesture('zoom', () => throw StateError('thrown before the first await'));
      await Future<void>.delayed(Duration.zero);
    }, (error, _) => uncaught.add(error));
    expect(uncaught, isEmpty);
  });

  test('a control the capturer has still runs', () async {
    var ran = false;
    runCameraGesture('zoom', () async => ran = true);
    await Future<void>.delayed(Duration.zero);
    expect(ran, isTrue);
  });
}
