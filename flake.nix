{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    serbinjulius = {
      url = "github:serbinjulius/system?dir=nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
#    stylix = {
#      url = "github:nix-community/stylix";
#      inputs.nixpkgs.follows = "nixpkgs";
#    };
  };

     

  outputs = { self, nixpkgs, home-manager, serbinjulius, ... }: {
    nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./hosts/laptop/configuration.nix
#	stylix.nixosModules.stylix
	home-manager.nixosModules.home-manager
	{
          home-manager.useGlobalPkgs = true;
	  home-manager.useUserPackages = true;
	  home-manager.users.liwin = {
            imports = [
	      ./users/liwin.nix
	    ];
	  };
	}
	{ home-manager.users.liwin.home.packages = [ serbinjulius.packages.x86_64-linux.navitui ]; }
      ];
    };
  };
}
