{
  config,
  lib,
  pkgs,
  inputs,
  system,
  ...
}:
with lib;
with lib.my; let
  cfg = config.modules.desktop.hyprland;
  hyprpkgs = inputs.hyprland.packages.${system};
  hyprcapture = inputs.hyprcapture.packages.${system}.hyprcapture;
in {
  options.modules.desktop.hyprland.enable = mkEnableOption "hyprland";
  config = mkMerge [
    (mkIf (cfg.enable) {
      programs.hyprland = {
        enable = true;
        withUWSM = true;
        xwayland.enable = true;
        package = hyprpkgs.hyprland;
        portalPackage = hyprpkgs.xdg-desktop-portal-hyprland;
      };
      modules.desktop = {
        wayland.enable = true;
        flameshot.enable = false;
        bars.provider = "ashell";
        notifications.provider = "ashell";
      };
      home = {
        wayland.windowManager.hyprland = {
          enable = true;
          systemd.enable = false;
          configType = "lua";
          plugins = [
            hyprcapture
          ];
          package = hyprpkgs.hyprland;
          portalPackage = hyprpkgs.xdg-desktop-portal-hyprland;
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
        };
      };
      services.displayManager.sddm.wayland.enable = true;
      environment.systemPackages = with pkgs; [
        hyprpicker
        hyprshutdown
      ];
    })
    {
      nix.settings = {
        substituters = ["https://hyprland.cachix.org"];
        trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
      };
    }
  ];
}
