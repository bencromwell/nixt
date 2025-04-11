{
  description = "Assembly Template";

  inputs = {
    utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    utils,
  }:
    utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {inherit system;};
    in {
      devShell = pkgs.mkShell {
        buildInputs = with pkgs; [
          nasm
          gcc
          gdb
        ];

        shellHook = ''
          nasm --version
          gcc --version | head -n 1
          gdb --version | head -n 1
        '';
      };
    });
}
