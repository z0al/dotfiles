{ config, ... }:

let
  user = config.programs.git.settings.user;
in

{
  home.username = "ahmedtajelsir";

  # Prevent overriding our Git config with GIT_* vars
  home.sessionVariables = {
    GIT_AUTHOR_NAME = user.name;
    GIT_AUTHOR_EMAIL = user.email;
    GIT_COMMITTER_NAME = user.name;
    GIT_COMMITTER_EMAIL = user.email;
  };

  profiles = {
    kubernetes.enable = true;
    node.enable = true;
    python.enable = true;
    terraform.enable = true;
  };

  programs = {
    azure-cli.enable = true;
    claude-code.enable = true;
    codex.enable = true;
  };

  programs.up.target = "workbench";

  home.sessionPath = [
    "$HOME/.nix-profile/bin"
    "/nix/var/nix/profiles/default/bin"
  ];
}
