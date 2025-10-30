{
  description = "A unison project template";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      {
        packages = {
          codegen = pkgs.callPackage ./nix/codegen.nix { };
          nix-analysis = pkgs.callPackage ./nix/nix-analysis.nix { };
        };

        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            nixpkgs-fmt
            nix-output-monitor
            unison-ucm
          ];
        };
      });
}
