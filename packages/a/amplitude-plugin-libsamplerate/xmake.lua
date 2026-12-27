-- Copyright (c) 2025-present Sparky Studios. All rights reserved.
--
-- Licensed under the Apache License, Version 2.0 (the "License");
-- you may not use this file except in compliance with the License.
-- You may obtain a copy of the License at
--
--     http://www.apache.org/licenses/LICENSE-2.0
--
-- Unless required by applicable law or agreed to in writing, software
-- distributed under the License is distributed on an "AS IS" BASIS,
-- WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
-- See the License for the specific language governing permissions and
-- limitations under the License.

package("amplitude-plugin-libsamplerate")
  set_homepage("https://amplitudeaudiosdk.com/")
  set_description("The official Amplitude plugin for resampling audio using libsamplerate.")
  set_license("Apache-2.0")

  set_urls("https://github.com/AmplitudeAudio/plugin-libsamplerate.git")

  add_versions("0.1.0", "main")

  on_load(function(package)
    -- The game and the plugin must share one engine, linked the same way.
    package:add("deps", "amplitudeaudiosdk", { debug = package:is_debug(), configs = { shared = package:config("shared") } })
    package:add("deps", "libsamplerate")
  end)

  on_install(function(package)
    import("package.tools.xmake").install(package,
      { static_plugin = not package:config("shared"), as_package = true })
  end)
package_end()
