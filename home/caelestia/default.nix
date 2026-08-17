{ config, pkgs, inputs, system, lib, ... }:

{
  imports = [
    ../home.nix # obviously
    ./packages.nix # packages
    ./caelestia.nix
    ./programs.nix # everything else that is programs.<something>
    ./xdg.nix # for portals
  ];
}
