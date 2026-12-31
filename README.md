# GlaciuxOS

Personal NixOS flake — multi-host, multi-user, composable feature flags.

## Structure

```
├── flake.nix              # Flake entry point; exports nixosConfigurations
├── os.nix                 # Defines hosts/users lists, timezone; imports hosts + users + glaciux/nixos.nix + glaciux/home.nix
├── hosts/<name>/          # Per-host NixOS configuration
│   ├── default.nix        # Configures glaciux NixOS modules for this host
│   └── hardware-configuration.nix
├── glaciux/
│   ├── nixos.nix          # Imports shared NixOS modules
│   ├── homeBase.nix       # Extracted shared HM config (nix settings, basic programs)
│   ├── mods/              # Stores NixOS feature modules
│   ├── userMods/          # Stores Home Manager shared modules
│   └── home.nix           # Imports Home Manager modules
├── users/<name>.nix       # Per-user Home Manager config (configures glaciux HM modules)
│   └── default.nix        # Applies userFactory for each user in the users list
└── lib/
    ├── userFactory.nix    # Wraps each user's HM config
    ├── secrets.nix        # Shared nix-secrets recipient aliases (host SSH public keys)
    └── storageBox.nix     # Shared storage-box config (connection data + rclone/ssh shapes)
```

## Enabled by default

These modules have `enable = mkDefault true`:

**NixOS** — `appimage`, `flatpak`, `hardware`, `nh`, `nix-ld`, `nixSecrets`, `oom`, `tailscale`
**Home Manager** — `btop`, `direnv`, `eza`, `foot`, `git`, `keepassxc`, `neovim`, `nixSecrets`, `rclone`, `ssh`, `zsh`

## Shared configuration (`lib/`)

Config that would otherwise be duplicated — needed by several users, hosts,
or modules — is defined **once** in `lib/` and imported where needed (single
source of truth).

- **Rule of thumb:** if the same value would be written in two places (two
  user files, two host files, or two modules), extract it to `lib/` instead
  of copying it.
- **`lib/` files are pure data:** plain attrsets, or functions of `home`
  when a value needs the user's home directory. No options, no module logic.
- **Define once, derive shapes:** shared values live in a `let` at the top
  of the file; each consumer shape is derived from them in the same file.
- **Modules stay generic:** modules in `glaciux/` import the `lib/` data and
  merge it with user-provided options, so users can still extend or override.
- **Adding a host or user:** host/user-specific values stay in
  `hosts/<host>/default.nix` and `users/<name>.nix`. If the new host or user
  needs config that already exists elsewhere, import or extend the shared
  `lib/` data — never copy values into the host/user file.

## Module options reference

### NixOS modules (`glaciux/mods/`)

| Module | Required options | Optional options |
|--------|-----------------|------------------|
| `appimage` | — | — |
| `brave` | — | `useBraveOrigin` (bool, default false) |
| `btrfsMaintenance` | `fs.<name>.mountPoint` | — |
| `distributedBuilds` | — | `remoteHost`, `sshUser` (default "hyperion"), `isBuilder` |
| `fancontrol` | — | — (ThinkPad-only, opt-in) |
| `flatpak` | — | — |
| `gaming` | — | `server.enable`, `server.virtualDisplay` |
| `gui` | — | `defaultUser` |
| `hardware` | — | `laptop.enable`, `wireless.enable`, `graphics32Bit` (default false) |
| `immich` | `mediaLocation` | `host` (default "0.0.0.0"), `port` (default 2283), `openFirewall` (default true) |
| `ios` | — | — |
| `linkding` | — | — |
| `llamaCpp` | `modelsDir` | `package`, `host` (default "127.0.0.1"), `port` (default 12400), `extraSettings` |
| `navidrome` | `musicFolder`, `backupPath` | — |
| `nh` | — | — |
| `nixLd` | — | — |
| `nixSecrets` | — | — |
| `ollama` | — | `host` (default "0.0.0.0"), `loadModels` (default []), `package` |
| `oom` | — | — |
| `openssh` | — | `allowUsers` (default []) |
| `swap` | — | `size` (GB, default 8), `zswapPool` (default 25) |
| `swRaid` | — | `mailAddress` (default "") |
| `tailscale` | — | — |
| `virtualisation` | — | — |
| `webdav` | `directory` | — |

### Home Manager modules (`glaciux/userMods/`)

| Module | Required options | Optional options |
|--------|-----------------|------------------|
| `backrest` | — | — |
| `git` | — | `userName`, `userEmail` |
| `nixSecrets` | — | — |
| `rclone` | — | `remotes` (attrs, merged with shared remotes from `lib/`) |
| `ssh` | — | `extraSettings` (attrs) |
| `syncthing` | `passwordFile` | — |
| `zsh` | — | — |
