# Amplitude Audio xmake Repository

The [xmake](https://xmake.io) packages of the [Amplitude Audio SDK](https://github.com/AmplitudeAudio/sdk) and its official plugins. You need xmake 3.0.4 or later, and a C++20 compiler.

## Use

Add the repository and the packages to your `xmake.lua`:

```lua
add_repositories("amplitude-audio https://github.com/AmplitudeAudio/repo-xmake.git")
add_requires("amplitudeaudiosdk", "amplitude-plugin-vorbis", { configs = { shared = true } })

target("game")
  set_kind("binary")
  set_languages("c++20")
  add_files("src/*.cpp")
  add_packages("amplitudeaudiosdk", "amplitude-plugin-vorbis")
```

| Package | Library to load | Identifier for static linking |
| ------- | --------------- | ----------------------------- |
| `amplitudeaudiosdk` | | |
| `amplitude-plugin-flac` | `AmplitudeCodecFlac` | `FlacCodec` |
| `amplitude-plugin-libsamplerate` | `AmplitudeLibsamplerateResampler` | `LibsamplerateResampler` |
| `amplitude-plugin-vorbis` | `AmplitudeCodecVorbis` | `VorbisCodec` |

## Shared or static

The packages are static libraries by default, like the other packages of xmake. Set `shared` to `true` for the SDK and all its plugins, or for none of them: the game and its plugins must share one engine.

Static plugins are referenced with `AM_STATIC_LINK_PLUGIN()`, then registered with `Engine::RegisterStaticPlugins()`. This is the only choice on iOS and Android.

Shared plugins are loaded with `Engine::LoadPlugin()`. The engine searches them next to the executable, so copy them there, with the library of the SDK:

```lua
target("game")
  if is_plat("linux") then
    add_rpathdirs("$ORIGIN")
  elseif is_plat("macosx") then
    add_rpathdirs("@loader_path")
  end

  after_build(function(target)
    for _, pkg in ipairs(target:orderpkgs()) do
      if pkg:name():startswith("amplitude") then
        for _, file in ipairs(pkg:libraryfiles()) do
          if file:endswith(".dll") or file:endswith(".so") or file:endswith(".dylib") then
            os.vcp(file, target:targetdir())
          end
        end
      end
    end
  end)
```

See the [documentation](https://docs.amplitudeaudiosdk.com/nightly/integration/initializing-the-engine/#plugins) to learn more.

## Windows

The SDK uses the `MD` runtime, even in debug builds. Your project and all its packages must use it too:

```lua
set_runtimes("MD")
add_requireconfs("*", { configs = { runtimes = "MD" } })
```

## License

Licensed under the [Apache License 2.0](LICENSE).
