
{
  config,
  lib,
  ...
}:
with lib;
with lib.my; let
  cfg = config.modules.desktop.bars;
in {
  options.modules.desktop.bars = {
    enable = mkEnableOption "Bars";
    provider = mkOption {
      type = types.enum ["built-in" "ashell" "noctalia"];
      default = "built-in";
      description = ''The bar provider to use.'';
    };
  };
  config = mkIf cfg.enable {
    modules.desktop.bars = {
      ashell.enable = cfg.provider == "ashell";
    };
  };
}
