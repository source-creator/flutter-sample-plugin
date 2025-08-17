
import 'sampleplug_platform_interface.dart';

class Sampleplug {
  Future<String?> getPlatformVersion() {
    return SampleplugPlatform.instance.getPlatformVersion();
  }
}
