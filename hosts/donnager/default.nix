{pkgs, ...}: {
  imports = [
    ./hardware-configuration.nix
  ];
  modules = {
    # theme.active = "Catppuccin";
    theme.active = "Tokyo Night";
    desktop = {
      gaming = {
        steam.enable = true;
        minecraft.enable = true;
        lutris.enable = false;
        others.enable = true;
      };
      qtile.enable = false;
      hyprland.enable = true;
    };
    dev.latex.enable = true;
    services = {
      audiobookshelf.enable = true;
    };
  };
  services.hardware.openrgb.enable = true;
  modules.autoStart = ["openrgb -p Off"];
  home.wayland.windowManager.hyprland.extraLuaFiles = {
    "hyprdisplays.lua" = ./hyprdisplays.lua;
  };
  environment.systemPackages = [
    pkgs.my.vscode-factoriomod-debug
  ];
}
