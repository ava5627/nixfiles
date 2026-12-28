{
  config,
  lib,
  ...
}:
with lib;
with lib.my; let
  cfg = config.modules.desktop.notifications.swaync;
in {
  options.modules.desktop.notifications.swaync.enable = mkEnableOption "Sway Notification Center";
  config = mkIf cfg.enable {
    home.services.swaync = {
      enable = true;
      settings = {
        widgets = [
          "title"
          "dnd"
          "menubar"
          "mpris"
          "volume"
          "notifications"
        ];
        # widget-config = {
        #   menubar = {
        #     "buttons#color" = {
        #       label = "Color Picker";
        #       actions = [
        #         {
        #           label = "Pick Color";
        #           command = "hyprpicker";
        #         }
        #       ];
        #     };
        #   };
        # };
      };
    };
  };
}
