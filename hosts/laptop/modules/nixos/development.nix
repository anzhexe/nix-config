{
  pkgs,
  pkgs-unstable,
  ...
}: {
  nixpkgs.overlays = [
    (self: super: {devenv = pkgs-unstable.devenv;})
    (self: super: {code-cursor = pkgs-unstable.code-cursor;})
  ];

  environment.systemPackages = with pkgs; [
    devenv
    direnv
    micromamba
    gcc
    clang
    pkg-config
    vscode
    deno
    code-cursor
    pkgs-unstable.codex
    pkgs-unstable.cursor-cli
    ghostty
    pkgs-unstable.jetbrains.goland
    bun
    uv
    pkgs-unstable.jetbrains.pycharm-professional
  ];
}
