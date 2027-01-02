# output/default.nix
# turn every `dish.languages.<name>` into `packages.<system>.dish-<name>`
{ lib, ... }:
{
  perSystem =
    { config, ... }:
    {
      # each language is a attribute set under
      # config.dish.language in the form
      # rust = { icon = "xxx"; ... };
      packages = lib.mapAttrs' (
        language: cfg:
        let
          name = "dish-${language}";
        in
        lib.nameValuePair name (
          config.dish.shell._pkg {
            inherit name;
            inherit (cfg) icon color packages;
          }
        )
      ) config.dish.languages;
    };
}
