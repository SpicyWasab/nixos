{ inputs, pkgs, ... }:

{
  imports = [
    ../xdg.nix
    ../cli.nix # shell and cli programs

    ./packages/misc.nix
    ./packages/programming.nix

    # gui apps I use
    ./gui-common.nix

    # my niri desktop settings
    ./niri

    # music
    ./mpd.nix
    ./syncthing.nix # to sync my music library c:
  ];

  home = {
    username = "wasab";
    homeDirectory = "/home/wasab";
    stateVersion = "25.05";
  };

  # let home manager install and manage itself
  programs.home-manager.enable = true;
}
