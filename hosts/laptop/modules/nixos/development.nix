{
  pkgs,
  pkgs-unstable,
  ...
}: {
  nixpkgs.overlays = [
    (self: super: {devenv = pkgs-unstable.devenv;})
    (self: super: {code-cursor = pkgs-unstable.code-cursor;})
    (self: super: {jetbrains.goland = pkgs-unstable.jetbrains.goland;})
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
    ghostty
    jetbrains.goland
    bun
    uv
  ];
}
