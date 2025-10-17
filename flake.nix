{
  description = "My NixOS Configuration";

  inputs = {
    # Use the latest stable NixOS (25.05 as of late 2024/early 2025)
    # You can also use "nixos-unstable" for bleeding edge
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";
    
    # Home manager for user environment management
    home-manager = {
      url = "github:nix-community/home-manager/release-25.05";
      # Make home-manager use the same nixpkgs as the system
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Hardware quirks repository (helpful for laptop-specific configs)
    nixos-hardware.url = "github:nixos/nixos-hardware";
  };

  outputs = { self, nixpkgs, home-manager, nixos-hardware, ... }@inputs: {
    nixosConfigurations = {
      # Hostname for your ASUS Zenbook
      zenbook = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          # Your system configuration
          ./configuration.nix
          
          # Home manager module
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.reeves = import ./home.nix;
          }
        ];
      };
    };
  };
}
