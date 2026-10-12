{ ... }:

{
  services.syncthing = {
    enable = true;
    settings = {
      gui.user = "wasab";
      devices = {
        "nothing-phone" = { id = "2OGG3FD-WGDZZP4-4V3AYSD-XEFBM7J-DTHHQJO-YV5RLL6-IV64YH6-TAEVCAK"; };
      };
      folders = {
        "Musiques" = {
          path = "/home/wasab/Musiques/Personal Collection";
          devices = [ "nothing-phone" ];
        };
      };
    };
  };
}