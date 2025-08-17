#include "include/sampleplug/sampleplug_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "sampleplug_plugin.h"

void SampleplugPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  sampleplug::SampleplugPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
