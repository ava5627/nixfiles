{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
with lib.my; let
  cfg = config.modules.desktop.wayland;
in {
  options.modules.desktop.wayland.enable = mkBool true "Wayland";
  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      wl-clipboard
      wlr-randr
    ];
    home = {
      systemd.user.services.way-displays.Unit.ConditionEnvironment = mkOverride 1000 "";
      services.way-displays = {
        enable = true;
        settings = {
          ORDER = [
            "DP-2"
            "DP-3"
            "DP-1"
          ];
        };
      };
    };
  };
}
