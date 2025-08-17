import 'package:flutter_test/flutter_test.dart';
import 'package:sampleplug/sampleplug.dart';
import 'package:sampleplug/sampleplug_platform_interface.dart';
import 'package:sampleplug/sampleplug_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSampleplugPlatform
    with MockPlatformInterfaceMixin
    implements SampleplugPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final SampleplugPlatform initialPlatform = SampleplugPlatform.instance;

  test('$MethodChannelSampleplug is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSampleplug>());
  });

  test('getPlatformVersion', () async {
    Sampleplug sampleplugPlugin = Sampleplug();
    MockSampleplugPlatform fakePlatform = MockSampleplugPlatform();
    SampleplugPlatform.instance = fakePlatform;

    expect(await sampleplugPlugin.getPlatformVersion(), '42');
  });
}
