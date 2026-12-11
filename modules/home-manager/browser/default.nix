{ config, lib, pkgs, ... }:
let
  cfg = config.modules.browser;
in
{

  options.modules.browser = {
    enable = lib.mkEnableOption "enable browser module";
    package = lib.mkOption {
      description = "Which firefox package to use";
      default = pkgs.firefox;
    };
  };

  config = lib.mkIf cfg.enable {
    programs.firefox = {
      enable = true;
      package = cfg.package;
      configPath = "${config.xdg.configHome}/mozilla/firefox";
      languagePacks = [
        "en-US"
        "de"
      ];
    };
  };
}
