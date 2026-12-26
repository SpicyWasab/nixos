{ inputs, pkgs, ... }:

{
  imports = [
    ./programs.nix # everything else that is programs.<something>
    ./xdg-portals.nix # for portals specific to
    ./cursor.nix # for cursor, and also for icons
    ./noctalia.nix # noctalia shell
  ];
}
