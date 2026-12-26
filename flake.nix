{
  description = "A simple NixOS flake, but I put it in my .config folder";

  # nixConfig = {
  #   # will be appended to the system-level substituters
  #   extra-substituters = [
  #     # nix community's cache server
  #     "https://nix-community.cachix.org"
  #     "https://noctalia.cachix.org"
  #   ];

  #   # will be appended to the system-level trusted-public-keys
  #   extra-trusted-public-keys = [
  #     # nix community's cache server public key
  #     "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
  #     "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
  #   ];
  # };

  inputs = {
    # NixOS official package source, using the nixos-24.11 branch here
    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    home-manager = {
      # url = "github:nix-community/home-manager/release-25.11";
      url = "github:nix-community/home-manager";
      # The `follows` keyword in inputs is used for inheritance.
      # Here, `inputs.nixpkgs` of home-manager is kept consistent with
      # the `inputs.nixpkgs` of the current flake,
      # to avoid problems caused by different versions of nixpkgs.
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helium = {
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    fprintSurface = {
      url = "github:SpicyWasab/libfprint-SLG-nixos";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    luciole = {
        url = "github:noctalia-dev/luciole/cachix";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs:
    let system = "x86_64-linux";
    in {
      # Please replace my-nixos with your hostname
      nixosConfigurations = {
        wasab-slg2-nixos = nixpkgs.lib.nixosSystem {
            inherit system;
            specialArgs = { inherit inputs system; };
            modules = [
              # in order to make fingerprint working
              # apparently I should put this at the start of this array
              # according to https://lantian.pub/en/article/modify-computer/nixos-packaging.lantian/
              {
                nixpkgs.overlays = [
                  (final: prev: {
                    libfprint = inputs.fprintSurface.packages."${prev.system}".libfprint;

                    fprintd = prev.fprintd.override {
                      libfprint = final.libfprint;
                    };
                  })

                  inputs.helium.overlays.default
                ];
              }


              # Import the previous configuration.nix we used,
              # so the old configuration file still takes effect
              ./configs/configuration.nix
              ./configs/niri.nix

              home-manager.nixosModules.home-manager
              {
                home-manager.useGlobalPkgs = true;
                home-manager.useUserPackages = true;
                home-manager.backupFileExtension = "bak";

                # TODO replace ryan with your own username
                home-manager.users.wasab = import ./home/niri;

                # Optionally, use home-manager.extraSpecialArgs to pass arguments to home.nix
                home-manager.extraSpecialArgs = { inherit inputs system; };
              }
            ];
          };
        };
      };

  }
