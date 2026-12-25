# Evaluation-only check: the NixOS module builds with the Nixpkgs of the host, and the `package`
# options restore the packages built with the locked Nixpkgs.
{
  pkgs,
  self,
  nixosSystem,
}:

let
  inherit (pkgs) lib;
  system = "x86_64-linux";
  locked = self.packages.${system};

  # A host whose Nixpkgs differs from the one locked by this flake.
  installed =
    settings:
    let
      host = nixosSystem {
        modules = [
          self.nixosModules.default
          {
            nixpkgs.hostPlatform = system;
            nixpkgs.overlays = [
              (_final: prev: {
                zenity = prev.zenity.overrideAttrs { twintail_nix_test = "host"; };
              })
            ];
            boot.isContainer = true;
            system.stateVersion = "26.05";
            programs.twintaillauncher = { enable = true; } // settings;
          }
        ];
      };
    in
    map (package: package.drvPath) host.config.environment.systemPackages;

  isLauncher = lib.hasInfix "-twintaillauncher-";
  host = lib.filter isLauncher (installed { });
  pinned = lib.filter isLauncher (installed { package = locked.twintaillauncher; });
in
assert lib.assertMsg (
  lib.length host == 1 && host != pinned
) "the module does not build with the Nixpkgs of the host";
assert lib.assertMsg (
  pinned == [ locked.twintaillauncher.drvPath ]
) "the package option does not restore the locked package";
pkgs.runCommand "twintail-nix-module" { } "touch $out"
