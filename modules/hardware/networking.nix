{
  config,
  lib,
  ...
}:
with lib;
with lib.my; let
  cfg = config.modules.hardware.networking;
  applet = config.modules.desktop.networking.applet;
in {
  options.modules = {
    hardware.networking.enable = mkBool true "Networking";
    desktop.networking.applet.enable = mkBool true "Network applet";
  };
  config = mkIf cfg.enable {
    networking.networkmanager.enable = true;
    programs.nm-applet.enable = applet.enable;
    networking.firewall.enable = false;
    services = {
      resolved.enable = true;
      printing.enable = true;
      openssh = {
        enable = true;
      };
    };
  };
}
