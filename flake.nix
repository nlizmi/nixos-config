{
  description = "nixos configuration flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    todo = {
      url = "github:nlizmi/todo";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    septabee = {
      url = "github:Ap6661/septabee-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    umbriel.url = "github:noctalia-dev/umbriel/cachix";
    luciole.url = "github:noctalia-dev/luciole/cachix";
    zotero.url = "github:retorquere/zotero-pkg";
    discord-phoenix = {
      url = "github:efetutorial/discord-phoenix-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };

  outputs = inputs: let
    mkHost = host: inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
        inputs.home-manager.nixosModules.default
        inputs.septabee.nixosModules.default
        inputs.umbriel.nixosModules.default
        inputs.nix-flatpak.nixosModules.nix-flatpak

        {
          home-manager.users.nlizmi.imports = [
            inputs.umbriel.homeModules.default
            inputs.luciole.homeModules.default
          ];
        }

        ./hosts/${host}
        ./hosts/${host}/hardware-configuration.nix
      ];
    };
  in {
    nixosConfigurations = {
      frogtop = mkHost "frogtop";
      toadinator = mkHost "toadinator";
    };
  };
}
