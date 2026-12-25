# lib/default.nix
# do imports
{self, inputs, ... } :
{
  # TODO replace by import-tree
  imports = [
    ./merge.nix
    ./mkshell.nix
    ./options.nix
  ];
}
