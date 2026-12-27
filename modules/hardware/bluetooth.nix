{
  config,
  lib,
  ...
}:
with lib;
with lib.my; let
  cfg = config.modules.hardware.bluetooth;
in {
  options.modules = {
    hardware.bluetooth.enable = mkBool true "Bluetooth support";
    desktop.bluetooth.applet.enable = mkBool true "Bluetooth applet";
  };
  config = mkIf cfg.enable {
    hardware.bluetooth = {
      enable = true;
      settings = {
        General = {
          Enable = "Source,Sink,Media,Socket";
        };
      };
    };
    services.blueman = {
       enable = true;
    };
    home.services.blueman-applet.enable = config.modules.desktop.bluetooth.applet.enable;
  };
}
