{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    mypkgs.url = "path:./mypkgs";
    mypkgs.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { nixpkgs, home-manager, mypkgs, ... }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
  in {
    # NixOS rebuild output
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit mypkgs;
        inherit system;
      };
    
      modules = [
        ./system/configuration.nix
      ];
    };

    # HomeManager rebuild output
    homeConfigurations.bor = home-manager.lib.homeManagerConfiguration {
      inherit pkgs;

      extraSpecialArgs = {
        inherit mypkgs;
        inherit system;
      };

      modules = [
        ./home-manager/home.nix
      ];
    };
  };
}

