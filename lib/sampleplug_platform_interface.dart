import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'sampleplug_method_channel.dart';

abstract class SampleplugPlatform extends PlatformInterface {
  /// Constructs a SampleplugPlatform.
  SampleplugPlatform() : super(token: _token);

  static final Object _token = Object();

  static SampleplugPlatform _instance = MethodChannelSampleplug();

  /// The default instance of [SampleplugPlatform] to use.
  ///
  /// Defaults to [MethodChannelSampleplug].
  static SampleplugPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [SampleplugPlatform] when
  /// they register themselves.
  static set instance(SampleplugPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
