# devshell for rust
{self, inputs, ... } :
{
  perSystem = {pkgs, system, self', config', ...} :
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
    packages.dish-rust = config'.dish.shell._pkg {
      name = "dish-rust";
      icon = "\\uE7A8";
      packages = unstable;
    };
  };
}
