{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    umbriel = {
      url = "github:noctalia-dev/umbriel";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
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

     

  outputs = { self, nixpkgs, home-manager, umbriel, noctalia, serbinjulius, ... }: {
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
	      umbriel.homeModules.default
	      noctalia.homeModules.default
	    ];
	  };
	}
	{ home-manager.users.liwin.home.packages = [ serbinjulius.packages.x86_64-linux.navitui ]; }
      ];
    };
  };
}
