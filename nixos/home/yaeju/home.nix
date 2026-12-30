{ config, pkgs, inputs, lib, ... }:

{
  imports = 
    [
      ./modules/packages.nix

      ./modules/cli/direnv.nix
      ./modules/cli/claude-code.nix
      ./modules/cli/packages.nix

      ./modules/desktop/file-manager.nix
      ./modules/desktop/browser.nix
      ./modules/desktop/hyprland.nix
      ./modules/desktop/quickshell.nix
      ./modules/desktop/obs.nix
      ./modules/desktop/packages.nix

      ./modules/system/font.nix
      ./modules/system/clipboard.nix
      ./modules/system/gtk.nix
      ./modules/system/xdg.nix
    ];

  home.username = "yaeju";
  home.homeDirectory = "/home/yaeju";
  home.stateVersion = "26.05";
  home.pointerCursor = {
    enable = true;
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;
    size = 24;
  };

  home.sessionVariables = {
    XDG_CONFIG_HOME = "${config.home.homeDirectory}/.config";
    XDG_DATA_HOME = "${config.home.homeDirectory}/.local/share";
  };
}

