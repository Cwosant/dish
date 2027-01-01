# prompt.nix
# simple zsh prompt configuration
{ pkgs, ...} :

"
icon=$'${icon}'
arrow=$'\uE0B0'
PROMPT="%K{${color}}%F{black} %~ $icon %k%F{${color}}$arrow%f "
