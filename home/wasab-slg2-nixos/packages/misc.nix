{ pkgs, ... }:

{
    home.packages = with pkgs; [
      # icons
      adwaita-icon-theme
      morewaita-icon-theme

      # cursors
      bibata-cursors # I don't think I need to put this here ? idk

      # fonts
      font-awesome # to delete at some point ? I think I added it with waybar. Unsure if Caelestia need these.
      pkgs.nerd-fonts.meslo-lg
      pkgs.nerd-fonts.fira-code
    ];
}
