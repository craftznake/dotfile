{
  description = "my nix config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    darwin = {
      url = "github:lnl7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-registry = {
      url = "github:nixos/flake-registry";
      flake = false;
    };
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    jj-starship-overlay = {
      url = "github:dmmulroy/jj-starship";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    herdr = {
      url = "github:herdrdev/herdr-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      darwin,
      home-manager,
      rust-overlay,
      jj-starship-overlay,
      herdr,
      ...
    }:
    let
      lib = nixpkgs.lib;

      # machine identity lives in an untracked file
      machine =
        if builtins.pathExists ./local/machine.nix then
          import ./local/machine.nix
        else
          throw ''
            local/machine.nix is missing.
            cp local/machine.nix.example local/machine.nix and fill it in.
          '';
      inherit (machine) system;

      # pinned Go module proxy
      goproxy = machine.goproxy or (builtins.getEnv "GOPROXY");

      overlays = [
        rust-overlay.overlays.default
        jj-starship-overlay.overlays.default
        (import ./overlays { inherit goproxy; })
        (final: prev: { herdr = herdr.packages.${system}.default; })
      ];

      pkgs = import nixpkgs {
        inherit system overlays;
        config.allowUnfree = true;
      };

      # Identity is set at the entry points only
      homeModules = [
        ./modules/home
        {
          home.username = machine.user;
          home.homeDirectory = machine.home;
        }
      ];
    in
    {
      darwinConfigurations.default = darwin.lib.darwinSystem {
        inherit system;

        specialArgs = {
          username = machine.user;
          hostname = machine.host;
          inherit (machine) uid;
        };
        modules = [
          ./modules/darwin
          { nixpkgs.overlays = overlays; }
          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.${machine.user}.imports = homeModules;
          }
        ];
      };
      homeConfigurations = lib.optionalAttrs (!pkgs.stdenv.hostPlatform.isDarwin) {
        default = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = homeModules;
        };
      };

      formatter.${system} = pkgs.nixfmt-tree;
    };
}
