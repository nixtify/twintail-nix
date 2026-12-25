---
name: validate
description: Check, build and test twintail-nix. Use after every file change, before every commit, and when CI fails.
---

# Validate

```bash
nix flake show --no-write-lock-file
nix flake check --no-write-lock-file --print-build-logs
nix build .#twintaillauncher --no-write-lock-file --print-build-logs
test -x ./result/bin/twintaillauncher
```

- Git-track new files first, otherwise the flake does not see them.
- `flake.lock` must stay unchanged unless the task is a dependency update.
- For documentation-only changes, `nix flake show` is enough.
- The checks do not start the graphical launcher or a game. Say so when you report results.
