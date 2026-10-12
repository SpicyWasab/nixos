{ pkgs, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    extraLuaFiles = {
      "config" = {
        content = ./hyprland-lua-config/main.lua;
        autoLoad = true;
      };
    };
  };
}
