{ ... }:

{
  programs.noctalia = {
    enable = true;
    settings = {
      backdrop.enabled = true;
      bar = {
        default = {
          capsule = true;
          capsule_group = [
            {
              accordion = false;
              accordion_direction = "end";
              border_width = 1.0;
              enabled = true;
              fill = "surface_container";
              id = "g2";
              members = [
                "bluetooth"
                "network"
              ];
              opacity = 1.0;
              padding = 6.0;
              radius = 8.0;
            }
            {
              accordion = false;
              accordion_direction = "end";
              border_width = 1.0;
              enabled = true;
              fill = "surface_container";
              id = "g1";
              members = [
                "media"
                "spacer_2"
                "bar"
              ];
              opacity = 1.0;
              padding = 6.0;
              radius = 8.0;
            }
          ];
          capsule_radius = 8;
          center = [
            "privacy"
            "clock"
            "notifications"
          ];
          end = [
            "tray"
            "nix-monitor"
            "updates"
            "temp"
            "clipboard"
            "group:g2"
            "battery"
          ];
          margin_edge = 7;
          margin_ends = 7;
          radius = 10;
          start = [
            "wallpaper"
            "workspaces"
            "group:g1"
          ];
        };
        order = [ "default" ];
      };
      battery.warning_threshold = 20;
      brightness = {
        minimum_brightness = 0.04999999888241291;
        scheduled_night_brightness = 0.47999998927116394;
      };
      calendar = {
        account.personal_proton = {
          color = "primary";
          name = "Calendrier personnel";
          server_url = "<not on github>";
          type = "ics";
        };
        enabled = true;
      };
      config_version = 20;
      control_center.calendar = {
        hide_past_events = true;
        show_events_location = true;
        show_week_numbers = true;
      };
      desktop_widgets = {
        enabled = false;
        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };
        schema_version = 2;
        widget = { };
        widget_order = [ ];
      };
      idle = {
        behavior = {
          lock = {
            action = "lock";
            enabled = true;
            timeout = 300.0;
          };
          lock-and-suspend = {
            action = "lock_and_suspend";
            enabled = true;
            timeout = 900.0;
          };
          screen-off = {
            action = "screen_off";
            enabled = false;
            timeout = 600.0;
          };
        };
        behavior_order = [
          "lock"
          "screen-off"
          "lock-and-suspend"
        ];
      };
      location.auto_locate = true;
      lockscreen_widgets = {
        enabled = true;
        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };
        schema_version = 2;
        widget = {
          "lockscreen-login-box@eDP-1" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 768.0;
            cy = 834.0;
            output = "eDP-1";
            placement_height = 1024.0;
            placement_width = 1536.0;
            rotation = 0.0;
            settings = {
              background_color = "surface_container";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_media_controls = true;
              show_password_reveal = true;
              show_session_buttons = true;
              show_unlock_hint = true;
              show_weather = true;
            };
            type = "login_box";
          };
          lockscreen-widget-0000000000000002 = {
            box_height = 560.0;
            box_width = 608.0;
            cx = 768.0;
            cy = 424.0;
            output = "eDP-1";
            placement_height = 1024.0;
            placement_width = 1536.0;
            rotation = 0.0;
            settings = {
              background = false;
              background_opacity = 0.2;
              background_padding = 0;
              background_radius = 9;
              bar_width = 0.6000000000000001;
              bloom_intensity = 0.7000000000000001;
              fade_when_idle = false;
              inner_diameter = 0.8;
              primary_color = "secondary";
              ring_opacity = 0.7000000000000001;
              rotation_speed = 0.5;
              secondary_color = "tertiary";
              sensitivity = 0.5;
              visualization_mode = "wave_rings";
              wave_thickness = 0.8;
            };
            type = "fancy_audio_visualizer";
          };
          lockscreen-widget-0000000000000003 = {
            box_height = 112.0;
            box_width = 112.0;
            cx = 768.0;
            cy = 424.0;
            output = "eDP-1";
            placement_height = 1024.0;
            placement_width = 1536.0;
            rotation = -0.0;
            settings = {
              background = true;
              background_color = "surface";
              background_opacity = 0.7000000000000001;
              background_padding = 0;
              background_radius = 32;
              image_path = "/home/wasab/Images/Wallpapers/Image déposée.png";
              opacity = 1.0;
            };
            type = "sticker";
          };
          lockscreen-widget-0000000000000004 = {
            box_height = 64.0;
            box_width = 160.0;
            cx = 768.0;
            cy = 608.0;
            output = "eDP-1";
            placement_height = 1024.0;
            placement_width = 1536.0;
            rotation = 0.0;
            settings = {
              background = true;
              background_opacity = 0.7000000000000001;
              background_padding = 5;
              background_radius = 10;
              description = "@spicywasab";
              font_family = "MesloLGL Nerd Font";
              title = "Wasab'";
            };
            type = "label";
          };
          lockscreen-widget-0000000000000005 = {
            box_height = 96.0;
            box_width = 1536.0;
            cx = 768.0;
            cy = 976.0;
            output = "eDP-1";
            placement_height = 1024.0;
            placement_width = 1536.0;
            rotation = 0.0;
            settings = {
              background = false;
              bands = 128;
              centered = false;
              color_2 = "tertiary";
              mirrored = true;
              reversed = true;
              show_wave = false;
              show_when_idle = false;
            };
            type = "audio_visualizer";
          };
        };
        widget_order = [
          "lockscreen-widget-0000000000000002"
          "lockscreen-login-box@eDP-1"
          "lockscreen-widget-0000000000000003"
          "lockscreen-widget-0000000000000004"
          "lockscreen-widget-0000000000000005"
        ];
      };
      nightlight.enabled = true;
      plugins.enabled = [
        "noctalia/lyrics"
        "thaer99ob/default-apps"
        "dmopp/nixos-updates"
        "apex077/eyecare"
      ];
      shell = {
        greeter_sync.auto_sync = true;
        lang = "fr";
        launcher.category_icons_only = true;
        panel = {
          border_width = 2.0;
          clipboard_position = "top_right";
          open_near_click_session = true;
          open_near_click_wallpaper = true;
          session_placement = "floating";
          transparency_mode = "soft";
          wallpaper_placement = "floating";
        };
        password_style = "random";
        polkit_agent = true;
        screen_time_enabled = true;
        screenshot.directory = "/home/wasab/Images/Screenshots";
        session.grid = true;
        window_switcher.style = "grid";
      };
      theme = {
        builtin = "Noctalia";
        community_palette = "Oxocarbon";
        mode = "dark";
        source = "wallpaper";
        templates = {
          builtin_ids = [
            "gtk3"
            "gtk4"
            "kitty"
            "luciole"
            "niri"
          ];
          community_ids = [
            "obsidian"
            "zed"
            "thunderbird"
            "bat"
            "eza"
            "yazi"
          ];
        };
        wallpaper_scheme = "m3-fruit-salad";
      };
      wallpaper = {
        automation.enabled = true;
        directory = "/home/wasab/Images/Wallpapers";
        transition_on_startup = true;
      };
      widget = {
        bar = {
          auto_size = true;
          display_mode = "lyrics";
          show_glyph = false;
          type = "noctalia/lyrics:bar";
        };
        bluetooth.hide_when_no_connected_device = true;
        clock.anchor = true;
        media = {
          circular_album_art = true;
          hide_when_no_media = true;
          rotate_album_art = true;
          show_progress = true;
          title_scroll = "on_hover";
        };
        nix-monitor = {
          enabled = false;
          type = "avivbintangaringga/nix-monitor:nix-monitor";
        };
        notifications.hide_when_no_unread = true;
        privacy = {
          color = "tertiary";
          hide_inactive = true;
        };
        spacer_2 = {
          anchor = true;
          custom_label = "•";
          length = 0;
          type = "spacer";
        };
        updates.type = "dmopp/nixos-updates:updates";
      };
    };
  };
}
