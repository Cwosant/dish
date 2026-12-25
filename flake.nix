# the bootstraping tool for simplifying other flakes
{
  description = "Pastry is a tool to simplify making flakes";
  inputs = {
    # nixpkgs
    # An indirection through the flake registry.
    # override when using this
    nixpkgs = {
      type = "indirect";
      id = "nixpkgs";
    };
    pastry = {
      url = "github:Cwosant/pastry";
      inputs.nixpkgs.follows = "nixpkgs";
    }
    # just command runner
    just = {
      url = "github:casey/just";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # rust support
    fenix = {
          url = "github:nix-community/fenix";
          inputs.nixpkgs.follows = "nixpkgs";
        };

  };

  # add our cache as substituters
  nixConfig = {
    extra-substituters = [ "https://dish.cachix.org" ];
    extra-trusted-public-keys = [
      "dish.cachix.org-1:/4SLfDBzJQWTSA6wBcInS377vye65SuSMjcWKMqVvNA="
    ];
  };

  outputs =
    inputs@{ pastry, ... }:
    pastry.lib.mkFlake inputs (
      { self, ... }:
      {
        imports = [
        ]
        ++ (with pastry.flakeModules; [
          packages
          flake
          cache
        ]);

        pastry = {
            # TODO
            packages = {
              paths = [];
            specialArgs = _ : {
              inherit self inputs;
            };

        };
      }
    );
}
