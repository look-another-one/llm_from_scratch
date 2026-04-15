{
  description = "Learning AI";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
    		pkgs.uv
    		pkgs.gcc
    		pkgs.gnumake
          ];

          shellHook = ''
            source .venv/bin/activate
            uv sync
          '';
        };
      });
}
