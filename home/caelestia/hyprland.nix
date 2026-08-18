{ pkgs, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    extraLuaFiles = {
      "config.lua" = {
        content = ./hyprland-lua-config/main.lua;
        autoLoad = true;
      };
    };
  };
}
