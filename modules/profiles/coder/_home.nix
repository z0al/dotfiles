{ config, lib, ... }:

let
  cfg = config.profiles.coder;
in

{
  options.profiles.coder.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
  };

  config = lib.mkIf cfg.enable {
    programs = {
      coder.enable = lib.mkDefault true;

      vscode.enableCoderIntegration = lib.mkDefault true;
    };
  };
}
