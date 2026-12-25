{inputs, self, ...} :
{pkgs, ...} :
{
  languages = self.lib.listImportChildren ./.;
}
