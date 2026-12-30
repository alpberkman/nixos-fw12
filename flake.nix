{
  description = "NixOS configuration for fw12";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stopwatch = {
      url = "github:alpberkman/stopwatch";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    swallow = {
      url = "github:alpberkman/swallow";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    shade = {
      url = "github:alpberkman/shade";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, stopwatch, swallow, shade, ... }: {
    nixosConfigurations.fw12 = nixpkgs.lib.nixosSystem {
      modules = [
        ./hosts/fw12
        home-manager.nixosModules.home-manager
        {
          home-manager.users.aber.home.packages = [
            stopwatch.packages.x86_64-linux.default
            swallow.packages.x86_64-linux.default
            shade.packages.x86_64-linux.default
          ];
          home-manager.users.aber.programs.bash.initExtra = ''
            SWALLOW_APPS=(pcmanfm zathura feh mpv)
            source ${swallow.packages.x86_64-linux.default}/share/swallow/shell-integration.sh
          '';
        }
      ];
    };
  };
}
