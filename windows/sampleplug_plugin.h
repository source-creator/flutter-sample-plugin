#ifndef FLUTTER_PLUGIN_SAMPLEPLUG_PLUGIN_H_
#define FLUTTER_PLUGIN_SAMPLEPLUG_PLUGIN_H_

#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>

#include <memory>

namespace sampleplug {

class SampleplugPlugin : public flutter::Plugin {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows *registrar);

  SampleplugPlugin();

  virtual ~SampleplugPlugin();

  // Disallow copy and assign.
  SampleplugPlugin(const SampleplugPlugin&) = delete;
  SampleplugPlugin& operator=(const SampleplugPlugin&) = delete;

  // Called when a method is called on this plugin's channel from Dart.
  void HandleMethodCall(
      const flutter::MethodCall<flutter::EncodableValue> &method_call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
};

}  // namespace sampleplug

#endif  // FLUTTER_PLUGIN_SAMPLEPLUG_PLUGIN_H_
