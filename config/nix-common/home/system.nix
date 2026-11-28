{ pkgs, lib, ... }:
#########################
#
# Home manager system config
#
#########################
{
  # Nicely reload system units when changing configs
  systemd.user.startServices = lib.mkIf pkgs.stdenv.isLinux "sd-switch";

  home = {
    stateVersion = "24.05";
  };
}
