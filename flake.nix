{
  description = "NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    

    noctalia.url = "github:noctalia-dev/noctalia/cachix";

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    woomer.url = "github:coffeeispower/woomer";

    };
     
nixConfig = {
  extra-substituters = [ "https://noctalia.cachix.org" ];
  extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
};
  outputs = { self, nixpkgs, mangowm, noctalia, nixvim, woomer, ... }:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;

        specialArgs = {
          inherit mangowm nixvim woomer;
        };

        modules = [
          ./hardware-configuration.nix
          ./configuration.nix
          ./desktop/soft/nixvim.nix
					#	  ./modules/sddm.nix

          mangowm.nixosModules.mango
          noctalia.nixosModules.default
	  nixvim.nixosModules.nixvim
	  

        ];

      };
    };
}
