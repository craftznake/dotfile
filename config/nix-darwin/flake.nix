{
  description = "My macOS system configuration";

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
    { nixpkgs, darwin, home-manager, rust-overlay, jj-starship-overlay, herdr, ... }:
    let
      supportedSystems = [ "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs supportedSystems (system: f system);
      system = builtins.currentSystem;
      overlays = [
          rust-overlay.overlays.default
          jj-starship-overlay.overlays.default
          (import ../nix-common/overlays )
          (final: prev: { herdr = herdr.packages.${system}.default; })
      ];

      # Resolved from the shell invoking `nix build`/`darwin-rebuild`
      # (see `makefile`), so this flake works on whatever machine it's
      # run on without hardcoding a specific host.
      username = builtins.getEnv "USER";
      hostname = builtins.getEnv "HOST";
      uidStr = builtins.getEnv "UID";

      assertNonEmpty =
        name: value:
        if value == "" then
          throw "${name} is empty; run via `make` (which exports it) or export ${name} yourself, and pass --impure"
        else
          value;
    in
    {
      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);
      darwinConfigurations."${assertNonEmpty "HOST" hostname}" = darwin.lib.darwinSystem {
        inherit system ;
        specialArgs = {
          username = assertNonEmpty "USER" username;
          uid = builtins.fromJSON (assertNonEmpty "UID" uidStr);
          inherit hostname;
        };
        modules = [
          ./modules/darwin/index.nix
          { nixpkgs.overlays = overlays; }
          home-manager.darwinModules.home-manager
          {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.${username} =  {
                  imports = [ ../nix-common/home/index.nix];
                  home.username = username;
                  home.homeDirectory = "/Users/${username}";
              };
          }
        ];
      };
    };
}
