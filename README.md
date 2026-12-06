# NixOS #

## TODO ##

1. [ ] Fix non-default profiles cause Firefox/Librewolf to crash (when selected with `-P`, but strangely not `-P <profile-name>`)
2. [ ] Move local from `/etc/nixos` to `~/nixos`
3. [ ] Add other hosts 👀
4. [ ] Hyprland? 👀👀👀

## Goals ##

- Declarative, version-controlled, and repeatable deployments
- Coherence between hosts
- Learn something new!

## Layout ##

```
.
├── flake.lock # Lockfile for dependencies in `flake.nix`
├── flake.nix  # Entrypoint and dependencies
├── hosts      # Host-specific configuration
├── modules    # NixOS/system/shared configurations
└── users      # User-specific configuration
```

## Hosts ##

1. **`brick`**: My *brick*-of-a-laptop, an ASUS ROG Strix G531GT

## Users ##

1. **`callum`**: Me!
