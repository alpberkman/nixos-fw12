{
  description = "NixOS configuration for fw12";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }: {
    nixosConfigurations.fw12 = nixpkgs.lib.nixosSystem {
      modules = [
        ./hosts/fw12
        home-manager.nixosModules.home-manager
      ];
    };
  };
}
