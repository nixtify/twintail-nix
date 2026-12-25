<h1 align="center">twintail-nix</h1>

<p align="center"><b>TwintailLauncher as a real Nix package</b></p>

<p align="center">
One launcher for your anime-styled games, with Gamescope, GameMode and MangoHud ready to go.
</p>

<p align="center">
<a href="https://github.com/nixtify/twintail-nix/actions/workflows/ci.yml"><img alt="CI" src="https://github.com/nixtify/twintail-nix/actions/workflows/ci.yml/badge.svg?branch=main"></a>
</p>

---

### 1. Take a look

```bash
nix run github:nixtify/twintail-nix
```

### 2. Keep it

On NixOS, use the module. It also sets up 64-bit and 32-bit graphics, GameMode and Gamescope, which the games need or benefit from.

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    twintail-nix.url = "github:nixtify/twintail-nix";
  };

  outputs = { nixpkgs, twintail-nix, ... }: {
    nixosConfigurations.my-pc = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        twintail-nix.nixosModules.default
        { programs.twintaillauncher.enable = true; }
      ];
    };
  };
}
```

The module uses the Nixpkgs of your own configuration, so libraries are shared with the rest of your system instead of being installed a second time. `nix run` and `nix profile` use the tested revision from this repository.

If your Nixpkgs ever causes trouble, switch back to the tested build:

```nix
programs.twintaillauncher.package = inputs.twintail-nix.packages.${pkgs.stdenv.hostPlatform.system}.twintaillauncher;
```

On other distributions with Nix, or without the module:

```bash
nix profile add github:nixtify/twintail-nix
```

Your system then has to provide 64-bit and 32-bit graphics drivers itself.

### 3. Play

Start **TwintailLauncher** from your application menu or run `twintaillauncher`. It downloads games and Wine or Proton runners on its own. None of them are part of this package.

---

### What happens under the hood

| | |
| --- | --- |
| **Source** | The official [TwintailLauncher](https://github.com/TwintailTeam/TwintailLauncher) Linux release, pinned by hash |
| **Runtime** | A 32-bit and 64-bit environment that Proton and the Steam Linux Runtime accept |
| **Fixes** | A Winetricks patch for Visual C++ 2022 under Wine 11 |
| **Updates** | Checked daily, published only after a successful build |
| **Platform** | `x86_64-linux` |

### Something broken?

Winetricks writes its log to `~/.cache/twintaillauncher/winetricks.log`. Attach it when you open an [issue](https://github.com/nixtify/twintail-nix/issues).

<br>

<sub>Independent project, not affiliated with TwintailTeam. Licenses of the packaged components are listed in <a href="NOTICE.md">NOTICE.md</a>.</sub>
