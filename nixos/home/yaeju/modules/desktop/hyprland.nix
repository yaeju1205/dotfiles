{ config, pkgs, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;
  };

  home.packages = with pkgs; [
    hyprpaper
  ];

  services.hyprpaper.enable = true;

  xdg.configFile."hypr/.luarc.json".enable = false;
  xdg.configFile."hypr/hyprland.lua".enable = false;
  xdg.configFile."hypr/hyprland.conf".enable = false;
}

