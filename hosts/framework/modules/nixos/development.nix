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
    pkgs-unstable.vscode
    deno
    pkgs-unstable.code-cursor
    pkgs-unstable.codex
    pkgs-unstable.cursor-cli
    ghostty
    bun
    uv
  ];
}
