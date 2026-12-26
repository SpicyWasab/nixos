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

  # To move elsewhere ! just a draft
  # programs.fuzzel.enable = true; # Super+D in the default setting (app launcher)
  # programs.swaylock.enable = true; # Super+Alt+L in the default setting (screen locker)
  # programs.waybar.enable = true; # launch on startup in the default setting (bar)
  # services.mako.enable = true; # notification daemon
  # services.swayidle.enable = true; # idle management daemon
  # services.polkit-gnome.enable = true; # polkit
  # home.packages = with pkgs; [
  #   swaybg # wallpaper
  # ];
  programs.noctalia = {
      enable = true;
  };
}
