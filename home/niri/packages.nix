{ package, pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    # terminal browsers
    offpunk

    # gui apps (gnome core)
    # nautilus
    # sushi
    baobab
    gnome-disk-utility
    # mission-center
    decibels
    showtime
    loupe
    papers # papers has been usable for a while now
    warp

    # slowly replacing every gui app with an alternative
    # zathura # instead of evince (which was great)
    # imv
    # feh
    # qimgv
  ];
}
