{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.programs.azure-cli;
in

{
  options.programs.azure-cli.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
  };

  config = lib.mkIf cfg.enable {
    home.packages = [ pkgs.azure-cli ];
  };
}
