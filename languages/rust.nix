# languages/rust.nix
# devshell for rust
{ inputs, ... }:
{
  perSystem =
    { system, ... }:
    {
      dish.languages.rust = {
        icon = "\\uE7A8";
        # nightly rust
        packages = [ inputs.fenix.packages.${system}.default.toolchain ];
      };
    };
}
