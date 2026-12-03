{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.programs.vscode;
in

{
  options.programs.vscode.enableCoderIntegration = lib.mkOption {
    type = lib.types.bool;
    default = false;
  };

  config = lib.mkIf cfg.enableCoderIntegration {
    programs.vscode.profiles.default = {
      extensions = with pkgs.vscode-marketplace; [
        coder.coder-remote
      ];

      userSettings = {
        "remote.SSH.configFile" = config.programs.coder.sshConfigFile;
      };
    };
  };
}
