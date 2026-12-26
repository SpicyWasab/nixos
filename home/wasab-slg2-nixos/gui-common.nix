# this file contains every GUI app that I would like to have regardless of what DE or WM I'm using
# (in case I decide to rewrite parts of my config to use another WM or DE)
# (currently using niri !)

{ package, pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    # music and homeworks mood
    euphonica
    cavasik # cavalier is now deprecated for lack of maintenance upstream

    # disk management
    baobab
    gnome-disk-utility

    # file sharing
    warp

    # opening most common file format
    papers # papers has been usable for a while now
    decibels
    showtime
    loupe

    # file manipulations and editing
    libreoffice
    gimp
    audacity
    kdePackages.kdenlive
    zed-editor # code !

    # browser
    helium

    # e-mail
    thunderbird

    # rss
    newsflash

    # obsidian (vive la prépa)
    obsidian

    # anki (vive la prépaaaa)
    anki-bin

    # minecraft (waiting for horizon to land on nixpkgs ?)
    prismlauncher

    pika-backup # yay ! # à gérer une fois que j'aurais fait de l'espace
    planify
  ];
}
