# caelestia with hyprland, so let's use the same base
{
  config,
  pkgs,
  inputs,
  lib,
  ...
}:

{
  # just to try it out
  # imports = [ inputs.horizon.nixosModules.default ];

  # programs.horizon.enable = true;

  environment.systemPackages = with pkgs; [
    # brightnessctl
    # playerctl
    # powertop
    # libfprint
    # mako
    # xdg-desktop-portal-gtk
    # xdg-desktop-portal-gnome
    # gnome-keyring
  ];

  # Enable the COSMIC login manager
  programs.niri.enable = true;

  # services.greetd = {
  #   enable = true;
  #   settings = {
  #     default_session = {
  #       command = lib.getExe pkgs.tuigreet;
  #       user = "wasab";
  #     };
  #   };
  # };

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      cursor.size = 24;
      keyboard.layout = "us";
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
    };
  };

  # services.gvfs.enable = true; # required for nautilus
  # services.gnome.glib-networking.enable = true;
  # programs.dconf.enable = true; # trying really hard to make nautilus work with network fs since I now have a nextcloud instance
  # environment.sessionVariables.GIO_EXTRA_MODULES = "${config.services.gvfs.package}/lib/gio/modules";
  # environment.variables.GIO_EXTRA_MODULES = lib.mkForce config.environment.sessionVariables.GIO_EXTRA_MODULES;
  # services.displayManager.ly.enable = true;

  # services.blueman.enable = true;

  # hopefully Noctalia will now show battery level
  services.upower.enable = true;

  # for hyprland electron apps
  # environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # security.pam.services.hyprlock = {}; # not sure I even need this but welp
  # security.rtkit.enable = true;

  # to allow kdeconnect
  # networking.firewall = rec {
  #   allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
  #   allowedUDPPortRanges = allowedTCPPortRanges;
  # };

  # programs.ssh.startAgent = true;

  services.fprintd.enable = true;
}
