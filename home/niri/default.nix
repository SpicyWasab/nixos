{ inputs, pkgs, ... }:

{
  imports = [
    # inputs.caelestia-shell.homeManagerModules.default # can't make it work for now # works now
    ../home.nix # obviously
    ./packages.nix # packages
    ./programs.nix # everything else that is programs.<something>
    # ./xdg.nix # for portals
    ./cursor.nix # for cursor, and also for icons
  ];
  programs.noctalia = {
      enable = true;
  };
}
