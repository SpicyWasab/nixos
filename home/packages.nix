{ package, pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
      # survival kit
      fastfetch # can't live without it
      eza
      zip
      unzip
      xz
      bat
      htop
      nodejs # my favourite scripting language ngl
      yazi

      # jdk # required for libreoffice base to work

      # ocaml !
      ocamlPackages.utop # vive la m2i
      ocaml # just ocaml...
      ocamlPackages.ocaml-lsp
      dune_3 # projet de PRG1
      # bintools-unwrapped # doesn't compile somehow
      gcc # can't believe I never installed it here. C btw

      nixd # nix language server !
      nil # also a nix language server

      # for scientific calculation (vive la prépa)
      octave

      newsflash # rss feeds

      # latex (vive la prépa, le TIPE, et peut-être un jour la recherche)
      (texlive.combine { inherit (texlive) scheme-basic minted upquote standalone preview; })

      # typst seems interesting, maybe I should take class notes with it instead of obsidian ?
      typst
      tinymist

      # icons
      adwaita-icon-theme
      morewaita-icon-theme
      # hicolor-icon-theme
      # hoping it will work
      gsettings-desktop-schemas
      glib

      #other gnome related things (nautilus)
      # Greffons GStreamer complets pour lire AAC/M4A/MP4
      gst_all_1.gstreamer
      gst_all_1.gst-plugins-base
      gst_all_1.gst-plugins-good
      gst_all_1.gst-plugins-bad
      gst_all_1.gst-plugins-ugly
      gst_all_1.gst-libav

      # Générateurs de miniatures pour l'audio et la vidéo
      ffmpegthumbnailer

      # fonts
      font-awesome

      # cursors
      bibata-cursors

      # color schemes for stylix
      base16-schemes

      # for some extensions to work
      # libgda5 # for copyous
      # libgda6 # because libgda5 doesn't seem to work

      # distrobox # putain de TIPE AHHHHHHHHH

      # protonmail-bridge

      zed-editor # trying this thanks to a recommandation of one of my classmates

      # trying to make phoenix work
      discord

      yt-dlp # for download "script" to work in cli.nix
      python314Packages.bgutil-ytdlp-pot-provider # hopefully I can make this work

      pkgs.nerd-fonts.meslo-lg
      pkgs.nerd-fonts.fira-code
    ]; # ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);
}
