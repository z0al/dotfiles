{ config, lib, ... }:

let
  cfg = config.programs.coder;
in

{
  options.programs.coder = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };

    sshConfigFile = lib.mkOption {
      type = lib.types.str;
      default = "${config.home.homeDirectory}/.ssh/coder.conf";
      description = "Writable SSH config file managed by Coder tooling (CLI and VS Code extension).";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.ssh.includes = [ cfg.sshConfigFile ];

    home.sessionVariables.CODER_SSH_CONFIG_FILE = cfg.sshConfigFile;
  };
}
