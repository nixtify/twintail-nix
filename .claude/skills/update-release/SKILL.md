---
name: update-release
description: Update TwintailLauncher to a new upstream release or refresh nixpkgs. Use for anything about versions, the DEB input, flake.lock, scripts/update.py or the update workflows.
---

# Update the release

```bash
python3 scripts/update.py                        # version and URL in flake.nix
nix flake update twintail_x86_64 --refresh       # source hash in flake.lock
```

Then follow the `validate` skill. Set `GITHUB_TOKEN` in the environment only if the API rate limit is hit, and never write it to a file.

- Upstream publishes no signature that this repository checks. The hash in `flake.lock` pins the DEB.
- After an update, check that the Winetricks patch still applies and that the workarounds in the `packaging` skill are still needed.

## Automation

- `update-upstream.yml` runs daily at 01:17 UTC, changes only `flake.nix` and `flake.lock`, and pushes to `main` after all checks pass. It also detects a DEB that was replaced under the same version.
- `update-nixpkgs.yml` runs daily at 03:07 UTC and changes only `flake.lock`.
- Both can be started manually and stop if `main` moved during validation.
- CI compares against the latest release, so it fails when a newer version exists. The fix is an update, not a change to CI.
