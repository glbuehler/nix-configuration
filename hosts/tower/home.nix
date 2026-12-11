{
  config,
  pkgs,
  lib,
  ...
}:
{
  imports = [
    ../../modules/home-manager
  ];

  home.username = "gideon";
  home.homeDirectory = "/home/gideon";

  home.stateVersion = "24.05";

  modules = {
    browser = {
      enable = true;
      package = pkgs.firefox;
    };
    fish.enable = true;
    ghostty.enable = true;
    git = {
      enable = true;
      userName = "Gideon Bühler";
      userEmail = "gideonbuehler18@gmail.com";
    };
    hyprland.home = {
      enable = true;
      autoStart = {
        "ws1" = [ (lib.getExe pkgs.ghostty) ];
        "ws2" = [ (lib.getExe config.programs.firefox.finalPackage) ];
        "ws10" = [ (lib.getExe pkgs.discord) ];
      };
      hostConfigPath = ./hyprland.lua;
    };
    theme.enable = true;
    tmux.enable = true;
  };

  home.packages = [
    pkgs.prismlauncher
  ];
}
