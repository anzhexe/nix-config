# nix-config

## Framework

Start with `hosts/framework/configuration.nix` for system settings and
`hosts/framework/home.nix` for Home Manager. Both list their imports explicitly.
Paths below are relative to `hosts/framework/`:

- `modules/nixos/desktop.nix`: GNOME, display manager, locales and keyboard layouts.
- `modules/nixos/applications.nix`: desktop packages and compatibility tools.
- `modules/nixos/development.nix`: development tools, Ghostty, Slack and unstable package choices.
- `modules/nixos/flatpak.nix`: Flatpak applications, overrides and update policy.
- `modules/home/`: shell, Git, tmux, shortcuts, extensions and file associations.

Shared system defaults live in `modules/nixos/` at the repository root.

## Build and rollback

From the repository root with the Syncthing input unlocked, build without
switching or updating the lock file:

```sh
nix build --no-write-lock-file --no-update-lock-file --no-link --print-out-paths .#nixosConfigurations.framework.config.system.build.toplevel
```

Keep the previous generation until the new one is verified. If necessary,
select it in the boot menu. To return to the previous system profile from a
running system, use `sudo nixos-rebuild switch --rollback`. This does not
restore application data or revert the checkout.
