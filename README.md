# nixos-config

Flake-based NixOS configuration with [Home Manager](https://github.com/nix-community/home-manager) and Secure Boot via [lanzaboote](https://github.com/nix-community/lanzaboote).

## Layout

```
flake.nix                  inputs and per-host outputs (mkHost helper)
hosts/<host>/              host-specific config (hardware, disk layout)
modules/common.nix         shared system config: locale, desktop, users, packages
modules/home.nix           Home Manager user config (git, bat, yazi, ...)
modules/secureboot.nix     lanzaboote Secure Boot setup
home/                      per-program configs: alacritty, neovim, tmux, zsh
```

## Hosts

| Host    | Description                          |
| ------- | ------------------------------------ |
| `t480s` | ThinkPad T480s, KDE Plasma 6, Secure Boot |

## Usage

Rebuild and switch (picks the entry matching the machine's hostname):

```sh
sudo nixos-rebuild switch --flake .
```

Or name the host explicitly:

```sh
sudo nixos-rebuild switch --flake .#t480s
```

Update inputs:

```sh
nix flake update
```

## Adding a host

1. Create `hosts/<name>/default.nix` (plus `hardware-configuration.nix` and any disk config).
2. Register it in `flake.nix`:
   ```nix
   nixosConfigurations = {
     <name> = mkHost "<name>";
   };
   ```

## Notes

- The git identity in `modules/home.nix` is a placeholder (`John Doe`). Replace it with your own, or keep your real identity in an untracked file.
- Secure Boot keys live in `/var/lib/sbctl` on the machine and are not part of this repo. See the lanzaboote docs for key enrollment.
- `system.stateVersion` is the release the machine was first installed with. Don't change it when upgrading.
