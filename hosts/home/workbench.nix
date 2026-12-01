{
  home.username = "ahmedtajelsir";

  profiles = {
    kubernetes.enable = true;
    node.enable = true;
    python.enable = true;
    terraform.enable = true;
  };

  programs = {
    claude-code.enable = true;
    codex.enable = true;
  };

  programs.up.target = "workbench";

  home.sessionPath = [
    "$HOME/.nix-profile/bin"
    "/nix/var/nix/profiles/default/bin"
  ];
}
