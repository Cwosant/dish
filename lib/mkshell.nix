# lib/mkshell.nix
# add function to make a custom shell
_ :
{
  perSystem = {pkgs, system, ...} :
  {
    # helper to make a dish-shell for a specific language
    config.lib.mkDishShell = { name, shell, runtimeInputs, ...} :
      pkgs.writeShellApplication {
        name = "dish-${name}";
        runtimeInputs = runtimeInputs.packages ++ shell.packages;
        text = ''
          ${shell.shellHook}
          exec zsh -i "$@"
        '';
    };
  };
}
