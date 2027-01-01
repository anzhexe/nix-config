{
  pkgs,
  pkgs-unstable,
  ...
}: {
  # Use unstable devenv everywhere, but select unstable Codex only here.
  nixpkgs.overlays = [
    (self: super: {devenv = pkgs-unstable.devenv;})
  ];

  environment.systemPackages = with pkgs; [
    # Project environments
    devenv
    direnv

    # Native toolchain
    gcc
    clang
    pkg-config

    # Command-line runtime, assistant and terminal
    deno
    pkgs-unstable.codex
    ghostty

    # JavaScript and Python tooling
    bun
    uv

    # Database and team applications
    azuredatastudio
    slack
  ];
}
