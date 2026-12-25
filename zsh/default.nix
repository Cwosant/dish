# build a zsh shell
{self, inputs, ... } :
{
  perSystem = {pkgs, lib, ...} :
  let
    omz = pkgs.callPackage ./oh-my-zsh {};
  in
  {
    # merge all omz options
    packages.zsh-shell = pkgs.mkShell (
     merge [ omz ]
    );
  };
}
