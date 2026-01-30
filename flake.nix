{
  description = "github.com/lavieja-pe/server.git";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in {
        devShells.default = pkgs.mkShell {
          name = "github.com/lavieja-pe/server";

          packages = with pkgs; [
						go
						goose
						golangci-lint
          ];
        };
      }
    );
}
