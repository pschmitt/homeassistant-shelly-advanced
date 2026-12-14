{
  description = "Home Assistant custom component: Shelly Advanced";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      # pkgs.home-assistant-custom-components.shelly_advanced
      overlays.default = final: prev: {
        home-assistant-custom-components = prev.home-assistant-custom-components // {
          shelly_advanced = final.callPackage ./nix/package.nix { };
        };
      };

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          shelly_advanced = pkgs.callPackage ./nix/package.nix { };
          default = self.packages.${system}.shelly_advanced;
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
