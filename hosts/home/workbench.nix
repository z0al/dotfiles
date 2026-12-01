{
  home.username = "ahmedtajelsir";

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
