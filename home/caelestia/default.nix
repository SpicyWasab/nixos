{ config, pkgs, inputs, system, lib, ... }:

{
  imports = [
    inputs.caelestia-shell.homeManagerModules.default # can't make it work for now
    ../home.nix # obviously
    ./packages.nix # packages
    ./hyprland.nix
    ./caelestia.nix
    ./programs.nix # everything else that is programs.<something>
    ./xdg.nix # for portals
  ];
}
