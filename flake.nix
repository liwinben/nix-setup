{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    moonshine = {
      url = "github:hgaiser/moonshine";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    serbinjulius = {
      url = "github:serbinjulius/system?dir=nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, moonshine, serbinjulius, ... }: {
    nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./hosts/laptop/configuration.nix
	home-manager.nixosModules.home-manager
	{
          home-manager.useGlobalPkgs = true;
	  home-manager.useUserPackages = true;
	  home-manager.users.liwin = {
            imports = [
	      ./home/users/liwin.nix
	    ];
	  };
	}
	{ home-manager.users.liwin.home.packages = with serbinjulius.packages.x86_64-linux; [ navitui nightjar ]; }
      ];
    };
    nixosConfigurations.chomusuke = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./hosts/chomusuke/configuration.nix
	moonshine.nixosModules.moonshine
	home-manager.nixosModules.home-manager
	{
          home-manager.useGlobalPkgs = true;
	  home-manager.useUserPackages = true;
	  home-manager.users.touka = {
            imports = [
              ./home/users/touka.nix
	    ];
	  };
	}
      ];
    };
  };
}
