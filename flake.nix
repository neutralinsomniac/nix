{
  description = "neutralinsomniac's nix config";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
    # nixpkgs-2505.url = "nixpkgs/nixos-25.05";

    nix-wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";
    nix-wrapper-modules.inputs.nixpkgs.follows = "nixpkgs";

    # pinned near the nixos-26.05 branch-off so the prebuilt index (built
    # against nixos-unstable) stays close to the system nixpkgs
    nix-index-database.url = "github:nix-community/nix-index-database/2026-05-17-060925";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";

    lanzaboote.url = "github:nix-community/lanzaboote/v1.0.0";
    lanzaboote.inputs.nixpkgs.follows = "nixpkgs";

    nixos-hardware.url = "github:neutralinsomniac/nixos-hardware";

    nixos-apple-silicon.url = "github:nix-community/nixos-apple-silicon";

    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";

    # ghostty.url = "github:ghostty-org/ghostty";

    helix.url = "github:helix-editor/helix";

    jujutsu.url = "github:jj-vcs/jj";

    ida-pro-overlay.url = "github:msanft/ida-pro-overlay";
    ida-pro-overlay.inputs.nixpkgs.follows = "nixpkgs";

    raptorboost.url = "github:neutralinsomniac/raptorboost";
    raptorboost.inputs.nixpkgs.follows = "nixpkgs";

    exocortex.url = "github:neutralinsomniac/exocortex";
    exocortex.inputs.nixpkgs.follows = "nixpkgs";

    subvocal.url = "git+ssh://git@github.com/neutralinsomniac/subvocal";
    subvocal.inputs.nixpkgs.follows = "nixpkgs";

    septabee.url = "github:Ap6661/septabee-flake";
    septabee.inputs.nixpkgs.follows = "nixpkgs";

    slippi.url = "git+ssh://git@github.com/neutralinsomniac/slippi-launcher";
    slippi.inputs.nixpkgs.follows = "nixpkgs";

    krane.url = "github:neutralinsomniac/krane";
    krane.inputs.nixpkgs.follows = "nixpkgs";

    antigravity-nix = {
      url = "github:jacopone/antigravity-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    let
      lib = inputs.nixpkgs.lib.extend (final: prev: import ./modules/_lib.nix inputs);

      # Auto-discover host definitions: every hosts/<name>.nix (skipping
      # underscore-prefixed files) becomes nixosConfigurations.<name>.
      hostFiles = builtins.attrNames (
        lib.filterAttrs (
          name: type: type == "regular" && lib.hasSuffix ".nix" name && !(lib.hasPrefix "_" name)
        ) (builtins.readDir ./hosts)
      );
    in
    {
      overlays.reticulum = import ./overlays/reticulum.nix;
      overlays.default = import ./overlays/reticulum.nix;

      nixosModules = {
        rnsd = ./modules/rnsd.nix;
        lxmd = ./modules/lxmd.nix;
        rngit = ./modules/rngit.nix;
        reticulum.imports = [
          ./modules/rnsd.nix
          ./modules/lxmd.nix
          ./modules/rngit.nix
        ];
        default.imports = [
          ./modules/rnsd.nix
          ./modules/lxmd.nix
          ./modules/rngit.nix
        ];
      };

      nixosConfigurations = builtins.listToAttrs (
        map (file: {
          name = lib.removeSuffix ".nix" file;
          value = import (./hosts + "/${file}") { inherit lib inputs; };
        }) hostFiles
      );
    };
}
