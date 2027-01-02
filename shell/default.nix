# build a zsh shell
{self, inputs, ... } :
let
  inherit (inputs.nixpkgs) lib;
in
{
  options = {
    # global options
  dish.zsh = with lib; {
    # TODO
    shellHook = mkOption {
      description = "string to append to shell hook";
      types = with types; string;
      default = "";
    };


    # also do the perSystem options :
    perSystem = inputs.flake-parts.lib.mkPerSystemOptions (with lib;
      {
        dish.shell = {
          type = mkOption {
            description = "what shell to use";
            type = lib.types.enum [ "zsh" ];
            default = "zsh";
          };

          _zsh = {
          package = mkOption {
            description = "zsh wrapped with plugins";
            type = with types; nullOr package;
            default = null;
          };
        };
        _pkg = mkOption {
          description = "the shell package to use";
          type = with types; nullOr package;
          default = null;
          };
        };
      });
  };
  };

  config = {
    perSystem = {pkgs, lib, config', ...} :
    let cfg = config'.dish.shell; in {
      # set the shell to use
      dish.shell._pkg = if cfg.type == "zsh" then cfg._zsh else null;

      # set zsh :
      dish.shell._zsh = pkgs.callPackage ./_zsh {};
    };
  };
}
