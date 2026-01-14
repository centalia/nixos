{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hyprland.url = "github:hyprwm/Hyprland";
    LazyVim = {
      url = "github:matadaniel/LazyVim-module";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  #outputs = inputs@{ self, nixpkgs, home-manager, hyprland, ... }:
  #outputs = inputs@{ self, nixpkgs, home-manager, lazyvim, ... }: 
  outputs = { nixpkgs, home-manager, ... }@inputs: 
  {
    nixosConfigurations."tuturuu" = nixpkgs.lib.nixosSystem
    {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.backupFileExtension = "backup";
          home-manager.users.salad = import ./home.nix;
        }
      ];
    };
  }; 
}
