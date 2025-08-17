//
//  Generated file. Do not edit.
//

// clang-format off

#include "generated_plugin_registrant.h"

#include <sampleplug/sampleplug_plugin.h>

void fl_register_plugins(FlPluginRegistry* registry) {
  g_autoptr(FlPluginRegistrar) sampleplug_registrar =
      fl_plugin_registry_get_registrar_for_plugin(registry, "SampleplugPlugin");
  sampleplug_plugin_register_with_registrar(sampleplug_registrar);
}
