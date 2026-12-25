# twintail-nix

Nix flake that packages the official TwintailLauncher DEB for `x86_64-linux`. Nothing is built from source.

## Skills (mandatory)

Before you start a task, match it against this table and load every skill that applies, without being asked. If the topic changes, load the matching skill then.

| Topic | Skill |
| --- | --- |
| Installation, flake outputs, NixOS module, overlay, README | `usage` |
| New launcher version, `flake.lock`, update workflows | `update-release` |
| `package.nix`, FHS environment, Winetricks patch, Proton, graphics, runtime errors | `packaging` |
| Any file change, before committing, and any CI failure | `validate` |

## Layout

- `flake.nix`: version, upstream DEB input, checks, overlay, NixOS module
- `package.nix`: unwrapped package and FHS environment
- `patches/`: Winetricks fix for Wine 11
- `tests/`: NixOS module check
- `scripts/update.py`: writes the new version and URL to `flake.nix`

## Rules

- Write everything in this repository in English: code, comments, docs, commit messages.
- Never commit secrets, personal data, private host names or local paths.
- Never package Wine, Proton or games. The launcher manages them.
- Keep this file short. Put commands and longer explanations into a skill, and add new skills to the table.
