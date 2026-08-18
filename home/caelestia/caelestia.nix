{ ... }:

{
  programs.caelestia = {
    enable = true;
    systemd = {
      enable = true; # if you prefer starting from your compositor
      target = "graphical-session.target";
      environment = [];
    };
    settings = {
      general = {
        battery = {
          warnLevels = [
            {
              level = 20;
              title = "Niveau de batterie faible";
              message = "Il est conseillé de brancher le chargeur.";
              icon = "battery_android_frame_2";
            }
            {
              level = 10;
              title = "Niveau de batterie très faible";
              message = "Le niveau de batterie a atteint un seuils très bas.";
              icon = "battery_android_frame_1";
            }
            {
              level = 5;
              title = "Niveau de batterie critique";
              message = "BRANCHEZ LE CHARGEUR IMMÉDIATEMENT !";
              icon = "battery_android_alert";
              critical = true;
            }
          ];
        };
      };
      background = {
        desktopClock = {
          enabled = true;
          position = "bottom-right";
        };
        visualiser = {
          enabled = true;
          autoHide = true;
        };
      };
      bar = {
        # persistent = false; # to edit, probably
        # showOnHover = false;
        scrollActions = {
          volume = false;
          brightness = false;
        };
        popouts = {
          activeWindow = false;
          tray = true;
          statusIcons = true;
        };
        statusIcons = [
          { id = "lockStatus"; enabled = true; }
          { id = "network"; enabled = true; }
          { id = "bluetooth"; enabled = true; }
          { id = "microphone"; enabled = true; }
          { id = "battery"; enabled = true; }
        ];
      };
      border = {
        rounding = 8;
      };
      dashboard = {
        showOnHover = false;
      };
      lock = {
        useWallpaper = true;
        # hideNotifs = true;
      };
      session = {
        icons = {
          hibernate = "lock";
        };
        commands = {
          hibernate = ["suspend"];
        };
      };
      utilities = {
        toasts = {
          configLoaded = false;
          nowPlaying = true;
          capsLockChanged = false;
          numLockChanged = false;
        };
        # vpn = {
        #   enabled = true;
        # };
        # quickToggles = [
        #   {
        #     id = "vpn";
        #     enabled = true;
        #   }
        # ];
      };
      paths = {
        wallpaperDir = "~/Images/Wallpapers";
        sessionGif = "~/Images/Caelestia/astro.gif";
      };
    };
    cli = {
      enable = true; # Also add caelestia-cli to path
      settings = {
        theme.enableGtk = true;
      };
    };
  };
}
