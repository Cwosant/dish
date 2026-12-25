# lib/options.nix
# add options to access lib helpers throughout the flake
{lib, ...} :
let
  option = lib.mkOption {
    type = lib.types.attrsOf lib.types.unspecified;
    default = { };
    description = "Custom per-system helper functions";
  };
in
{
  options.lib = option;
  config.perSystem = _ : {
    options.lib = option;
  };
}
