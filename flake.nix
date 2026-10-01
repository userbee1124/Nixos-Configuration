{
  description = "NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    

    noctalia.url = "github:noctalia-dev/noctalia";
    serpantinum.url = "github:ilyamiro/serpantinum";
    ambxst.url = "github:Axenide/Ambxst";
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
		 
  };
     

  outputs = { self, nixpkgs, mangowm, noctalia, nixvim, serpantinum, ambxst, ... }:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;

        specialArgs = {
          inherit mangowm noctalia nixvim serpantinum ambxst;
        };

        modules = [
          ./hardware-configuration.nix
          ./configuration.nix
          ./desktop/soft/nixvim.nix
					#	  ./modules/sddm.nix

          mangowm.nixosModules.mango
          noctalia.nixosModules.default
	  nixvim.nixosModules.nixvim
	  serpantinum.nixosModules.default
	  ambxst.nixosModules.default

        ];

      };
    };
}
