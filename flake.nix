{
  description = "Basic flake which provides typst tools";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { nixpkgs, ... }: {
    devShells = builtins.mapAttrs
      (system: pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            tinymist
            typst
          ];
        };
      })
      nixpkgs.legacyPackages;
  };
}
