{
  config,
  pkgs,
  username,
  ...
}: {
  imports = [
    # Shell and development
    ./modules/home/zsh.nix
    ./modules/home/git.nix
    ./modules/home/tmux.nix

    # Desktop tools, shortcuts and file associations
    ./modules/home/copyq.nix
    ./modules/home/dconf.nix
    ./modules/home/gradia.nix
    ./modules/home/extensions.nix
    ./modules/home/associations.nix
  ];

  # Home Manager account and compatibility
  home.username = "${username}";
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "25.11";
  programs.home-manager.enable = true;

  # Managed credentials
  sops = {
    age.sshKeyPaths = ["/home/${username}/.ssh/id_ed25519"];
    defaultSopsFile = ./secrets/default.yaml;
    secrets."user/keys/sops/private" = {};
  };

  sops.templates."keys.txt" = {
    content = ''${config.sops.placeholder."user/keys/sops/private"}'';
    path = "/home/${username}/.config/sops/age/keys.txt";
  };

  home.packages = with pkgs; [
    bat
  ];
}
