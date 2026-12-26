{ pkgs, inputs, ... }:

{
  # usual xdg user dirs
  xdg = {
    portal = {
      enable = true;
      # xdgOpenUsePortal = true;
      config.common = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [
          "luciole"
          "gtk"
        ];
      };
      extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      pkgs.xdg-desktop-portal-gtk
    ];
    };
  };
}
