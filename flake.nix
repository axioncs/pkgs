{
  description = "axioncs project flakes, aggregated behind a single input";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    ember.url = "github:axioncs/ember";
    chaostracer.url = "github:axioncs/chaostracer";
    hermes-nix.url = "github:axioncs/hermes-nix";
    phoenix-flake.url = "github:axioncs/phoenix-flake";
    twintaillauncher-flake.url = "github:axioncs/twintaillauncher-flake";
    surfshark-flake.url = "github:axioncs/surfshark-flake";
    harbor-flake.url = "github:axioncs/harbor-flake";
    llauncher-flake.url = "github:axioncs/llauncher-flake";
    artcraft-nix.url = "github:axioncs/artcraft-nix";
  };

  outputs =
    {
      self,
      nixpkgs,
      ember,
      chaostracer,
      hermes-nix,
      phoenix-flake,
      twintaillauncher-flake,
      surfshark-flake,
      harbor-flake,
      llauncher-flake,
      artcraft-nix,
    }:
    let
      system = "x86_64-linux";
      lib = nixpkgs.lib;
    in
    {
      packages.${system} = {
        ember = ember.packages.${system}.default;
        chaostracer = chaostracer.packages.${system}.default;
        hermes = hermes-nix.packages.${system}.default;
        hermes-desktop = hermes-nix.packages.${system}.desktop;
        phoenix = phoenix-flake.packages.${system}.default;
        twintaillauncher = twintaillauncher-flake.packages.${system}.default;
        surfshark = surfshark-flake.packages.${system}.default;
        harbor = harbor-flake.packages.${system}.default;
        harbor-beta = harbor-flake.packages.${system}.beta;
        harbor-stable = harbor-flake.packages.${system}.stable;
        llauncher = llauncher-flake.packages.${system}.default;
      }
      // lib.mapAttrs' (n: v: lib.nameValuePair "artcraft-${n}" v) artcraft-nix.packages.${system};

      apps.${system} = {
        phoenix = phoenix-flake.apps.${system}.default;
        surfshark = surfshark-flake.apps.${system}.default;
      };

      nixosModules = {
        ember = ember.nixosModules.default;
        hermes = hermes-nix.nixosModules.default;
        surfshark = surfshark-flake.nixosModules.default;
      };

      homeModules = {
        phoenix = phoenix-flake.homeModules.phoenix;
      };

      overlays = {
        artcraft = artcraft-nix.overlays.default;
      };
    };
}
