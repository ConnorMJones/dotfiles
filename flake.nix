{
  description = "flake configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixupkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    stylix = {
      url = "github:nix-community/stylix/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dev-shells = {
      url = "path:./dev-shells";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # dotflakes = {
    #   url = "path:./flakes";
    #   inputs.nixpkgs.follows = "nixpkgs";
    #   inputs.home-manager.follows = "home-manager";
    # };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixupkgs,
      stylix,
      home-manager,
      # dotflakes,
      ...
    }@glb:
    let
      common = [
        ./modules/apps.nix
        ./modules/audio.nix
        ./modules/bootloader.nix
        ./modules/locale.nix
        ./modules/shell.nix
        ./modules/users.nix
        ./modules/xdg.nix
      ];
      pkgs = nixpkgs.legacyPackages."x86_64-linux";
      upkgs = import nixupkgs {
        system = "x86_64-linux";
        config.allowUnfree = true;
      };
    in
    {
      nixpkgs.config.allowUnfree = true;
      nix.registry.nixpkgs.flake = nixpkgs;
      nixosConfigurations = {
        laptop = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          # access anything else in ... from glb build wide
          specialArgs = glb // {
            inherit upkgs;
          };
          modules = common ++ [
            ./hosts/laptop/configuration.nix
            ./hosts/laptop/hardware-configuration.nix
            ./modules/decor/stylix.nix
            ./modules/decor/fonts-cjk.nix
            ./modules/input-methods.nix
            ./modules/tablet.nix
            ./modules/nvidia.nix
            ./modules/gnome.nix
            ./modules/xserver.nix
            ./modules/keyboard.nix
            ./modules/dev.nix
            ./modules/services.nix
            ./modules/rtl8852ce.nix
            stylix.nixosModules.stylix
          ];
        };
      };
      homeConfigurations = {
        connor = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [
            # dotflakes.homeManagerModules.emacs
            ./users/connor/home.nix
          ];
        };
      };

      formatter.x86_64-linux = pkgs.nixfmt-tree;
    };
}
