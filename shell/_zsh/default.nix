{
  lib,
  writeShellApplication,
  writeTextDir,
  symlinkJoin,
  zsh,
  coreutils,
}:
{
  name,
  icon,
  color,
  packages,
}:
let
  path = lib.makeBinPath ([ zsh coreutils ] ++ packages);

  zshenv = writeTextDir ".zshenv" ''
    # skip /etc/zprofile and /etc/zshrc
    setopt NO_GLOBAL_RCS
  '';
  # TODO : make lang an option
  zshrc = writeTextDir ".zshrc" ''
    export PATH="${path}"
    # export LANG="''${LANG:-en_US.UTF-8}"
  '';

  zdotdir = symlinkJoin {
    name = "dish-${name}-zdotdir";
    paths = [ zshenv zshrc ];
  };
in
writeShellApplication {
  inherit name;
  text = ''
    export ZDOTDIR="${zdotdir}"
    exec ${zsh}/bin/zsh -i "$@"
  '';
}
