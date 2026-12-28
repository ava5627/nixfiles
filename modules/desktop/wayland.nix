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
      wl-clipboard # clipboard manager
      wlr-randr # display configuration tool
      grim # screenshot tool - takes screenshot
      slurp # screenshot tool - selects area
      waytator # screenshot tool - annotates screenshot
    ];
  };
}
