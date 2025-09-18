

import 'package:flutter_displaymode/flutter_displaymode.dart';

Future<void> setupDeviceMode() async {
  try {
    await FlutterDisplayMode.setHighRefreshRate();
  } catch (e) {
    /// noAPI - No API support. Only Marshmallow and above.
    /// noActivity - Activity is not available. Probably app is in background
  }
}