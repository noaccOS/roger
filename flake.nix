{
  inputs = {
    nixpkgs.url = "nixpkgs/nixpkgs-unstable";
    systems.url = "github:nix-systems/default";
    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import inputs.systems;

      perSystem =
        {
          pkgs,
          self',
          ...
        }:
        {
          packages.default = pkgs.buildGoModule {
            pname = "roger";
            version = "0.1.0";
            src = ./.;

            nativeBuildInputs = [ ];

            buildInputs = [ pkgs.go ];

            vendorHash = null;
          };

          devShells.default = pkgs.mkShell {
            packages = [
              pkgs.go
              pkgs.gopls
              pkgs.dprint
              pkgs.committed
              pkgs.golangci-lint
            ];
          };

          formatter = pkgs.nixfmt-tree;
        };
    };
}
