{
  pkgs,
  pkgs-unstable,
  ...
}: {
  nixpkgs.overlays = [
    (self: super: {devenv = pkgs-unstable.devenv;})
  ];

  environment.systemPackages = with pkgs; [
    devenv
    direnv
    micromamba
    gcc
    clang
    pkg-config
    deno
    pkgs-unstable.codex
    ghostty
    bun
    uv
    azuredatastudio
    discord
  ];
}
