# build a zsh shell
{self, inputs, ... } :
{
  imports = [ ./options.nix ];

  perSystem = {pkgs, lib, ...} :
  let

  in
  {
    # merge all omz options
    packages.zsh-shell = pkgs.mkShell (
     self._lib.merge [ omz ]
    );
  };
}
