{
  pkgs,
  lib,
  ...
}: {
  imports = [
    ./fonts.nix
    ../../../../modules/nixos/xserver.nix
    ../../../../modules/nixos/opengl.nix
    ../../../../modules/nixos/audio.nix
    ../../../../modules/nixos/bluetooth.nix
    ../../../../modules/nixos/gaming.nix
    ../../../../modules/nixos/logitech.nix
    # NOTE: See what broken in Wayland. https://gist.github.com/probonopd/9feb7c20257af5dd915e3a9f2d1f2277
    ./wayland.nix
  ];

  # Keep the package list in the same position relative to the imported modules.
  environment.systemPackages = import ./applications.nix pkgs;

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Workaround for GNOME autologin: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;

  # Thumbnailer service.
  services.tumbler.enable = true;

  # Override the shared locale and XKB defaults for this keyboard.
  i18n.defaultLocale = lib.mkForce "en_US.UTF-8";
  i18n.supportedLocales = lib.mkForce ["en_US.UTF-8/UTF-8" "ru_UA.UTF-8/UTF-8" "uk_UA.UTF-8/UTF-8"];
  services.xserver.xkb.layout = lib.mkForce "us,ru,ua";

  # Exclude these GNOME defaults.
  environment.gnome.excludePackages = with pkgs; [
    gnome-software
    gnome-system-monitor
    gnome-contacts
    gnome-music
    gnome-tour
    gnome-logs
    cheese
    gedit
    epiphany
    geary
    totem
    sound-theme-freedesktop
  ];

  # Uniform look for Qt and GTK applications
  qt = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita-dark";
  };
}
