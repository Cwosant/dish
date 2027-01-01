# build a zsh shell
{self, inputs, ... } :
{
  options = {
    # global options
  dish.zsh = with lib; {
    shellHook = mkOption {
      description = "string to append to shell hook";
      types = with types; string;
      default = "";
    };
  };

    # also do the perSystem options :
    perSystem = inputs.flake-parts.lib.mkPerSystemOptions (
      {
        dish.zsh = with lib; {
          package = mkOption {
            description = "zsh wrapped with plugins";
            types = with types; nullOr package;
            default = null;
          };
        };
      });
  };
}
