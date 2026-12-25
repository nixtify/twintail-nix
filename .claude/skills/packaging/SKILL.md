---
name: packaging
description: How TwintailLauncher runs under Nix. Use when changing package.nix or patches, or when debugging the FHS environment, Winetricks, Proton, SteamRT, graphics, controllers or file permissions.
---

# Packaging

`package.nix` has two layers: `unwrapped` (the patched DEB) and a multi-arch `buildFHSEnv` around it.

## Workarounds to keep

| What | Why |
| --- | --- |
| Winetricks patch | Wine 11 reports newer builtin `msvcp140` DLLs than the VC++ 2022 installer, so the DLLs are extracted explicitly |
| Winetricks Bash shebang and fixed `PATH` | It runs inside the downloaded SteamRT |
| `jsproxy.dll` permission fix in the entrypoint | Files copied from the Nix store stay read-only and break the next launch |
| `PRESSURE_VESSEL_FILESYSTEMS_RO=/nix/store` | SteamRT needs to see the Nix store |
| `PROTON_DLL_COPY=*` | Proton-CachyOS needs DLL copying while the prefix is created |
| Real `ldconfig` and `ld.so.cache` in the FHS root | Nested pressure-vessel containers require them |
| `GTK_IM_MODULE=xim`, `SDL_JOYSTICK_DISABLE_UDEV=1` | Match the Steam runtime for input and controllers |

- Do not reference the complete Mesa output, Wine or Proton. The `wrapper-runtime` check rejects that.
- Graphics drivers come from `/run/opengl-driver` and `/run/opengl-driver-32`.
- Winetricks log: `~/.cache/twintaillauncher/winetricks.log`

CI greps for several of these strings. If one changes on purpose, update `flake.nix` and `.github/workflows/ci.yml` too.
