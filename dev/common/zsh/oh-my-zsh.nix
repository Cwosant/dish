# TODO
# omz config for having nice shell
{ pkgs, ... }:
let
  zshConfig = pkgs.writeTextDir ".zshrc" ''
    export ZSH="${pkgs.oh-my-zsh}/share/oh-my-zsh"

    ZSH_THEME="robbyrussell"

    plugins=(
      git
      colored-man-pages
      command-not-found
    )

    source "$ZSH/oh-my-zsh.sh"

    # Common aliases
    alias ll="ls -lah"
    alias la="ls -A"
    alias rebuild="nix flake check"

    # History
    HISTSIZE=10000
    SAVEHIST=10000
    setopt HIST_IGNORE_DUPS
    setopt SHARE_HISTORY

    echo "Nix development environment loaded!"
  '';

in {
  packages = with pkgs; [
    zsh
    oh-my-zsh
  ];
  shellHook = ''
    export ZDOTDIR="${zshConfig}"
  '';
}
