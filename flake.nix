{
  description = "Flake templates";

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {inherit system;};
  in {
    devShells.${system}.default = pkgs.mkShell {};

    templates = {
      assembly = {
        path = ./assembly;
        description = "Assembly development";
        welcomeText = ''
          Assembly template created. The following tools are available in `nix develop`:

            - `nasm`
            - `gcc`
            - `gdb`
        '';
      };
    };
  };
}
