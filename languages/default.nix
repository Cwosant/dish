# languages/default.nix
# declare what a language is. each language file fills `dish.languages.<name>`
{ lib, ... }:
{
  perSystem = _: {
    options.dish.languages = lib.mkOption {
      description = "languages to build a shell for";
      default = { };
      type = lib.types.attrsOf (
        lib.types.submodule {
          options = {
            icon = lib.mkOption { type = lib.types.str; };
            color = lib.mkOption {
              type = lib.types.str;
              default = "blue";
            };
            packages = lib.mkOption {
              type = lib.types.listOf lib.types.package;
              default = [ ];
            };
          };
        }
      );
    };
  };
}
