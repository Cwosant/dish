# devshell for rust
{self, inputs, ... } :
{
  perSystem = {pkgs, system, self', ...} :
  let
    # stable rust :
    stable = with pkgs; [
      rustfmt
      cargo
    ];
    # nightly rust :
    unstable = with inputs.fenix.packages.${system}; [
                default.toolchain
            ];
  in
  {
    packages.dish-rust = self'._lib.mkDishShell {
      name = "dish-rust";
      shell = self'.packages.zsh-shell;
      runtimeInputs = unstable;
    };
  };
}
