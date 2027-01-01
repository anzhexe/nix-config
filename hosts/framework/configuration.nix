{
  config,
  pkgs,
  inputs,
  lib,
  username,
  hostname,
  ...
}: {
  imports = [
    ./hardware-configuration.nix

    # Shared system modules
    ../../modules/nixos/base.nix
    ../../modules/nixos/openssh.nix
    ../../modules/nixos/docker.nix
    ../../modules/nixos/laptop.nix

    # Framework desktop and services
    ./modules/nixos/desktop.nix
    ./modules/nixos/flatpak.nix
    ./modules/nixos/development.nix
    ./modules/nixos/syncthing.nix
  ];

  # Boot and firmware
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  services.fwupd.enable = true;

  # Network and local time
  networking.hostName = hostname;
  networking.networkmanager.enable = true;
  networking.firewall.enable = false;
  networking.nftables.enable = false;
  time.timeZone = "Europe/Lisbon";

  # Account provisioning
  sops.defaultSopsFormat = "yaml";
  sops.defaultSopsFile = ./secrets/default.yaml;
  sops.age.sshKeyPaths = ["/etc/ssh/ssh_host_ed25519_key" "/home/${username}/.ssh/id_ed25519"];
  sops.secrets."user/password/hashed" = {};
  sops.secrets."user/password/hashed".neededForUsers = true;

  # Users are immutable and managed by NixOS
  users.mutableUsers = false;

  users.users.${username} = {
    useDefaultShell = true;
    hashedPasswordFile = config.sops.secrets."user/password/hashed".path;
    isNormalUser = true;
    description = "Anzhelina Shevchuk";
    extraGroups = ["networkmanager" "wheel"];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPn0AqbDmJs3xBzTXajqnZVLt6iRp3TJaDXLNjlAkwZK"
    ];
  };

  # Remote access
  services.openssh.settings.PermitRootLogin = lib.mkForce "yes";
  users.users.root.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPn0AqbDmJs3xBzTXajqnZVLt6iRp3TJaDXLNjlAkwZK"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOofyljh8apzd0uqhV/TKpPAyxWaiH52wQwKvKXn1WDn"
  ];

  # Desktop login and authentication
  services.displayManager.autoLogin.enable = true;
  services.displayManager.autoLogin.user = username;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
    pinentryPackage = pkgs.pinentry-gnome3;
  };

  # Libraries for unpackaged programs belong here, not in systemPackages.
  programs.nix-ld.libraries = with pkgs; [
    libGL
    glibc
    gcc.cc.lib
  ];

  # Home Manager
  home-manager = {
    sharedModules = [
      inputs.sops-nix.homeManagerModules.sops
    ];
    extraSpecialArgs = {inherit inputs username;};
    backupFileExtension = "backup";
    users = {
      "${username}" = import ./home.nix;
    };
  };

  # Keep the original stateful defaults across release upgrades.
  system.stateVersion = "25.11";
}
