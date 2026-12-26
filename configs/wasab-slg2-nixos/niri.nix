# caelestia with hyprland, so let's use the same base
{
  config,
  pkgs,
  inputs,
  lib,
  ...
}:

{

  environment.systemPackages = with pkgs; [
    libfprint
  ];

  programs.niri.enable = true;

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      cursor.size = 24;
      # keyboard.layout = "fr";
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
    };
    passwordlessSyncUsers = [ "wasab" ];
  };

  services.gvfs.enable = true; # required for luciole

  # hopefully Noctalia will now show battery level
  services.upower.enable = true;

  services.fprintd.enable = true;
}
