{ package, pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    # music and homeworks mood
    amberol
    gnome-solanum # pomodoro timer
    # cavalier is defined in ./programs as a HM module
    cavasik # cavalier is now deprecated for lack of maintenance upstream
    euphonica

    # file manipulations and editing
    libreoffice
    gimp
    audacity
    # vscodium # I think since zed is better, especially for my laptop, I can remove this now
    kdePackages.kdenlive

    # zen browser (use a home-manager module later) (edit : module is broken)
    # inputs.zen-browser.packages."${system}".twilight # not using it anymore

    # helium browser
    helium

    # tor browser (just in case)
    # tor-browser # I mean, I can remove this I think

    thunderbird

    # obsidian (vive la prépa)
    obsidian

    # anki (vive la prépaaaa)
    anki-bin

    # selfhosted !
    pika-backup # yay ! # à gérer une fois que j'aurais fait de l'espace

    # now that someone gave me a wacom tablet
    # rnote
    # xournalpp # apparently there's a neat obsidian plugin so let's try this

    # pas une bonne idée avec la prépa mais faut bien que je profite un peu
    # heroic
    # steam
    prismlauncher

    # histoire de pouvoir vloguer avec le style à la seul sur mars
    # obs-studio

    # planifying things
    planify
  ];
}
