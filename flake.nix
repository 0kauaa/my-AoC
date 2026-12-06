{
  description = "flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        packageName = "my-advents-of-coding";

        myHaskellPackage = pkgs.haskellPackages.callCabal2nix packageName self {};

        devShell = pkgs.mkShell {
          buildInputs = with myHaskellPackage; [
            cabal-install
            stack
            haskell-language-server
          ];
        };
      in
      {
        packages.default = myHaskellPackage;
        devShells.default = devShell;
      }
    );
}
