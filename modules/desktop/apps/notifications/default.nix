{
  config,
  lib,
  ...
}:
with lib;
with lib.my; let
  cfg = config.modules.desktop.notifications;
in {
  options.modules.desktop.notifications = {
    enable = mkEnableOption "Notifications Module";
    provider = mkOption {
      type = types.enum ["none" "dunst" "swaync" "ashell" "noctalia"];
      default = "dunst";
      description = ''
        The notification provider to use.
      '';
    };
  };
  config = mkIf cfg.enable {
    modules.desktop.notifications = {
      dunst.enable = cfg.provider == "dunst";
      swaync.enable = cfg.provider == "swaync";
      ashell.enable = cfg.provider == "ashell";
    };
  };
}
