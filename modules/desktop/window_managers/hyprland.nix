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
      modules.desktop.wayland.enable = true;
      home.programs.feh.enable = true;
      programs.hyprland = {
        enable = true;
        withUWSM = true;
        xwayland.enable = true;
        package = hyprpkgs.hyprland;
        portalPackage = hyprpkgs.xdg-desktop-portal-hyprland;
      };
      modules.desktop = {
        dunst.enable = false;
        flameshot.enable = false;
        bluetooth.applet.enable = false;
        networking.applet.enable = false;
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
          # swaync = {
          #   enable = false;
          #   settings = {
          #     widgets = [
          #       "title"
          #       "dnd"
          #       "menubar"
          #       "mpris"
          #       "volume"
          #       "notifications"
          #     ];
          #     # widget-config = {
          #     #   menubar = {
          #     #     "buttons#color" = {
          #     #       label = "Color Picker";
          #     #       actions = [
          #     #         {
          #     #           label = "Pick Color";
          #     #           command = "hyprpicker";
          #     #         }
          #     #       ];
          #     #     };
          #     #   };
          #     # };
          #   };
          # };
        };
        programs = {
          hyprtoolkit = {
            enable = true;
          };
          ashell = {
            enable = true;
            systemd.enable = true;
            settings = {
              modules = {
                center = [
                  "WindowTitle"
                ];
                left = [
                  "Workspaces"
                ];
                right = [
                  "SystemInfo"
                  [
                    "Tray"
                    "Notifications"
                    "Tempo"
                    "Settings"
                  ]
                ];
              };
              workspaces = {
                visibility_mode = "MonitorSpecific";
                group_by_monitor = true;
                invert_scrolling_direction = "Mouse";
              };
              tempo = {
                weather_location = {
                  City = "Denver";
                };
              };
              system_info = {
                temperature = {
                  units = "Celsius";
                };
              };
              appearance = {
                bar = {
                  surface = "solid";
                };
              };
            };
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
