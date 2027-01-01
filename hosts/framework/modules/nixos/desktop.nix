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

  environment.systemPackages = with pkgs; [
    # Basic applications
    mpv
    keepassxc

    # Theming
    papirus-icon-theme

    # Thumbnailer for videos
    ffmpegthumbnailer

    # Keep the 26.05 commands without replacing the system Bluetooth daemon.
    (let
      btp = bluez.overrideAttrs (old: {
        outputs = old.outputs ++ ["btp"];
        postInstall = old.postInstall + ''
          install -Dm755 -t "$btp/bin" client/btpclient/{btpclient,btpclientctl}
        '';
      });
    in btp.btp)
    (linkFarm "lessecho" {"bin/lessecho" = "${less}/libexec/lessecho";})
  ];

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Workaround for GNOME autologin: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;

  # Thumbnailer service.
  services.tumbler.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Override some internationalisation properties.
  i18n.defaultLocale = lib.mkForce "en_US.UTF-8";
  i18n.supportedLocales = lib.mkForce ["en_US.UTF-8/UTF-8" "ru_UA.UTF-8/UTF-8" "uk_UA.UTF-8/UTF-8"];

  # Set up keyboard layouts
  services.xserver = {
    xkb.layout = lib.mkForce "us,ru,ua";
  };

  # Cleanup unused apps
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
