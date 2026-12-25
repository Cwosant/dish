# flake part module for supporting dev shells with toolchain
{
  self,
  inputs,
  ...
}:
let
  languages = self.lib.listDir ./languages;
in
{
  # TODO
}
