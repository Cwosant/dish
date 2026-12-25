# devshell for rust
# TODO : add option to select fenix toolchain (ie switch between minimal/complete)
{
  inputs, ...
}:
{pkgs, ...}:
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
  packages = unstable;
}
