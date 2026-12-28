{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.my; let
  cfg = config.modules.desktop.hyprland;
in {
  options.modules.desktop.hyprland.enable = mkEnableOption "hyprland";
  config = mkIf cfg.enable {
    programs.hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };
    modules.desktop = {
      wayland.enable = true;
      bars.provider = "ashell";
      notifications.provider = "ashell";
    };
    home = {
      wayland.windowManager.hyprland = {
        enable = true;
        systemd.enable = false;
        configType = "lua";
        extraConfig = ''
          require("hyprmain")
        '';
        extraLuaFiles = {
          "autostart.lua" =
            /*
            lua
            */
            ''
              hl.on("hyprland.start", function ()
                hl.dispatch(hl.dsp.exec_cmd("${concatStringsSep "\"))\n  hl.dispatch(hl.dsp.exec_cmd(\"" config.modules.autoStart}"))
              end)
            '';
        };
      };
      xdg.configFile = {
        "hypr/wallpaper.jpg".source = "${config.dotfiles.config}/camp_fire.jpg";
        "autostart.sh" = {
          text = ''
            #!/usr/bin/env bash
            ${concatStringsSep " &\n" config.modules.autoStart} &
          '';
          executable = true;
        };
      };
      services = {
        hyprpaper = {
          enable = true;
          settings = {
            splash = false;
            wallpaper = [
              {
                monitor = "";
                path = "${config.home.xdg.configHome}/hypr/wallpaper.jpg";
                fit_mode = "fill";
              }
            ];
          };
        };
        hyprpolkitagent = {
          enable = true;
        };
      };
      programs = {
        hyprtoolkit = {
          enable = true;
        };
        satty = {
          enable = true;
          settings = {
            general = {
              fullscreen = true;
              copy-command = "wl-copy";
              output-filename = "~/Pictures/Screenshots/screenshot-%Y-%m-%d_%H:%M:%S.png";
            };
          };
        };
      };
    };
    services.displayManager.sddm.wayland.enable = true;
    environment.systemPackages = with pkgs; [
      hyprpicker
      hyprshutdown
      grim
      slurp
    ];
  };
}
