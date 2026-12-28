{
  config,
  lib,
  ...
}:
with lib;
with lib.my; let
  cfg = config.modules.desktop.bars.ashell;
  nfcfg = config.modules.desktop.notifications.ashell;
in {
  options.modules.desktop = {
    notifications.ashell.enable = mkEnableOption "ashell notifications";
    bars.ashell.enable = mkEnableOption "ashell status bar";
  };

  config = mkIf cfg.enable {
    modules.desktop = {
      bluetooth.applet.enable = false;
      networking.applet.enable = false;
    };
    home.programs.ashell = {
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
            ([
                "Tray"
              ]
              ++ (optional nfcfg.enable "Notifications")
              ++ [
                "Tempo"
                "Settings"
              ])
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
}
