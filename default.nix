# shell/default.nix
# build a zsh shell
{ lib, ... }:
{
  # global options
  options.dish.zsh.shellHook = lib.mkOption {
    description = "string to append to shell hook";
    type = lib.types.lines;
    default = "";
  };

  config.perSystem =
    { pkgs, config, ... }:
    {
      options.dish.shell = {
        type = lib.mkOption {
          description = "what shell to use";
          type = lib.types.enum [ "zsh" ];
          default = "zsh";
        };
        _zsh.package = lib.mkOption {
          description = "builds a zsh wrapper: { name, icon, color, packages } -> package";
          type = lib.types.functionTo lib.types.package;
        };
        _pkg = lib.mkOption {
          description = "builder of the selected shell";
          type = lib.types.functionTo lib.types.package;
        };
      };

      config.dish.shell = {
        _zsh.package = pkgs.callPackage ./_zsh { };
        _pkg = config.dish.shell."_${config.dish.shell.type}".package;
      };
    };
}
