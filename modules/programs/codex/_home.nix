{ inputs, ... }:

{
  programs.codex = {
    mutableSettings = true;

    marketplaces.mattpocock = inputs.matt-skills;

    settings = {
      features.plugins = true;

      plugins."mattpocock-skills@mattpocock".enabled = true;

      desktop = {
        code-review-github-link-target = "github";
        open-link-in-target-preference = "external-browser";
        open-local-url-in-target-preference = "in-app-browser";
      };
    };
  };
}
