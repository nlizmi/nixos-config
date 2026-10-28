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
    # nix-vscode-extensions = {
    #   url = "github:nix-community/nix-vscode-extensions";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    todo = {
      url = "github:nlizmi/todo";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    septabee = {
      url = "github:Ap6661/septabee-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # umbriel = {
    #   url = "github:noctalia-dev/umbriel";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };

  outputs = inputs: {
    nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
        ./hardware-configuration.nix
        inputs.home-manager.nixosModules.default
        inputs.septabee.nixosModules.default

        # {
        #   home-manager.users.nlizmi.imports = [
        #     inputs.umbriel.homeModules.default
        #   ];
        # }
      ];
    };
  };
}
