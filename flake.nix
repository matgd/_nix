{
  description = "Cross-platform Home Manager configuration for Linux and macOS";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }:
    let
      # Function to generate a Home Manager configuration
      mkHomeConfig = { system, homeDirectory, modules }:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
        in
        home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = {
            username = "mateusz";
            inherit homeDirectory;
          };
          modules = [ ./home.nix ] ++ modules;
        };
    in
    {
      homeConfigurations = {
        linux-personal = mkHomeConfig {
          system = "x86_64-linux";
          homeDirectory = "/home/mateusz";
          modules = [ ./gui.nix ./linux.nix ./gaming.nix ];
        };

        linux-work = mkHomeConfig {
          system = "x86_64-linux";
          homeDirectory = "/home/mateusz";
          modules = [ ./gui.nix ./linux.nix ];
        };

        mac-work = mkHomeConfig {
          system = "aarch64-darwin";
          homeDirectory = "/Users/mateusz";
          modules = [ ./gui.nix ./mac.nix ];
        };
      };
    };
}
