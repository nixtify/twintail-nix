---
name: usage
description: How users consume twintail-nix. Use for any question or change about installation, flake outputs, the NixOS module, the overlay or the README.
---

# Usage

## Flake outputs

```text
packages.x86_64-linux.{default,twintaillauncher}
apps.x86_64-linux.{default,twintaillauncher}
checks.x86_64-linux.{package,module,wrapper-runtime}
nixosModules.default
overlays.default
```

## NixOS module

`programs.twintaillauncher.enable = true` installs the launcher and sets these with `mkDefault`, so users can override them:

- `hardware.graphics.enable` and `hardware.graphics.enable32Bit`
- `programs.gamemode.enable`
- `programs.gamescope.enable`

## Which Nixpkgs is used

- **Modules and overlay:** the Nixpkgs of the user's configuration, so libraries are shared with the system. No `inputs.nixpkgs.follows` is needed for that.
- **`nix run`, `nix profile` and `packages.*`:** the revision in this repository's `flake.lock`, which CI tests.
- **Fallback:** set `programs.twintaillauncher.package` to the matching `packages.<system>` output to use the locked revision in a module. Nix does not switch over by itself when a build fails.

Never let a module default point to `self.packages`: that brings back a second copy of every library. `tests/module.nix` guards this.

Without the module, add `inputs.twintail-nix.packages.${pkgs.stdenv.hostPlatform.system}.twintaillauncher` to `environment.systemPackages`. The host then has to provide 64-bit and 32-bit graphics drivers itself.

When an option or output changes, update the CI checks, this skill and `README.md` together.
