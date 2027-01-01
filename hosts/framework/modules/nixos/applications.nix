pkgs: let
  # BlueZ builds these clients but no longer installs them. Expose just
  # the clients without replacing the system Bluetooth daemon.
  bluezWithClients = pkgs.bluez.overrideAttrs (old: {
    outputs = old.outputs ++ ["btp"];
    postInstall =
      old.postInstall
      + ''
        install -Dm755 -t "$btp/bin" client/btpclient/{btpclient,btpclientctl}
      '';
  });

  # Less moved lessecho out of bin.
  lessecho = pkgs.linkFarm "lessecho" {"bin/lessecho" = "${pkgs.less}/libexec/lessecho";};
in
  with pkgs; [
    mpv
    keepassxc
    papirus-icon-theme
    ffmpegthumbnailer

    bluezWithClients.btp
    lessecho
  ]
