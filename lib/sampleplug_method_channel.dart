import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'sampleplug_platform_interface.dart';

/// An implementation of [SampleplugPlatform] that uses method channels.
class MethodChannelSampleplug extends SampleplugPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('sampleplug');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
