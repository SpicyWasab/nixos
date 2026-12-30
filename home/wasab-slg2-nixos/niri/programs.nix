{ inputs, config, ... }:

{
  imports = [ inputs.luciole.homeModules.default ];

  # terminal I use on WM
  programs.kitty = {
    enable = true;
    settings = {
      confirm_os_window_close = 1; # j'allais le désactiver mais ça vient de me sauver
      background_opacity = "0.75";
      background_blur = "5";
    };
    extraConfig = ''
      include ${config.xdg.configHome}/kitty/themes/noctalia.conf
    '';
  };

  # noctalia's file explorer
  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "grid";
        show_hidden = false;
      };
    };
  };
}
