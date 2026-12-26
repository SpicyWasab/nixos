{
  description = "A simple NixOS flake, but I put it in my .config folder";

  inputs = {
    # NixOS official package source, using the nixos-24.11 branch here
    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    stylix = {
      url = "github:nix-community/stylix/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      # url = "github:nix-community/home-manager/release-25.11";
      url = "github:nix-community/home-manager";
      # The `follows` keyword in inputs is used for inheritance.
      # Here, `inputs.nixpkgs` of home-manager is kept consistent with
      # the `inputs.nixpkgs` of the current flake,
      # to avoid problems caused by different versions of nixpkgs.
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      # IMPORTANT: we're using "libgbm" and is only available in unstable so ensure
      # to have it up-to-date or simply don't specify the nixpkgs input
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

    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # horizon = {
    #   url = "github:forge-sa/horizon-nixos";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };

  outputs = { self, nixpkgs, home-manager, stylix, ... }@inputs:
    let system = "x86_64-linux";
    in {
      # Please replace my-nixos with your hostname
      nixosConfigurations = {
        hyprland = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs system; };
          modules = [
            # Import the previous configuration.nix we used,
            # so the old configuration file still takes effect
            ./configs/configuration.nix
            ./configs/hyprland.nix

            ./stylix.nix # for apps and system-wide styling (grub / plymouth)

            stylix.nixosModules.stylix

            home-manager.nixosModules.home-manager
            # walker.homeManagerModules.default
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "bak";

              # TODO replace ryan with your own username
              home-manager.users.wasab = import ./home/hyprland;

              # Optionally, use home-manager.extraSpecialArgs to pass arguments to home.nix
              home-manager.extraSpecialArgs = { inherit inputs system; };
            }
          ];
        };

        gnome = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs system; };
          modules = [
            # in order to make fingerprint working
            # apparently I should put this at the start of this array
            # according to https://lantian.pub/en/article/modify-computer/nixos-packaging.lantian/
            ({
              nixpkgs.overlays = [
                (final: prev: {
                  libfprint = inputs.fprintSurface.packages."${prev.system}".libfprint;

                  fprintd = prev.fprintd.override {
                    libfprint = final.libfprint;
                  };

                  # libfprint-tod = inputs.fprintSurface.packages."${prev.system}".libfprint-tod;

                  # gnome-control-center = prev.gnome-control-center.overrideAttrs (oldAttrs: {
                  #   nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ final.pkg-config ];
                  #   buildInputs = oldAttrs.buildInputs ++ [ final.libfprint ];
                  # });
                })

                # Trying to get GNOME Control Center to work with fingerprint
              ];
            })

            # Import the previous configuration.nix we used,
            # so the old configuration file still takes effect
            ./configs/configuration.nix
            ./configs/gnome.nix

            # ./stylix.nix # for apps and system-wide styling (grub / plymouth)

            home-manager.nixosModules.home-manager
            # walker.homeManagerModules.default
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "bak";

              # TODO replace ryan with your own username
              home-manager.users.wasab = import ./home/gnome;

              # Optionally, use home-manager.extraSpecialArgs to pass arguments to home.nix
              home-manager.extraSpecialArgs = { inherit inputs system; };
            }
          ];
        };

        caelestia = nixpkgs.lib.nixosSystem {
            inherit system;
            specialArgs = { inherit inputs system; };
            modules = [
              # in order to make fingerprint working
              # apparently I should put this at the start of this array
              # according to https://lantian.pub/en/article/modify-computer/nixos-packaging.lantian/
              ({
                nixpkgs.overlays = [
                  (final: prev: {
                    libfprint = inputs.fprintSurface.packages."${prev.system}".libfprint;

                    fprintd = prev.fprintd.override {
                      libfprint = final.libfprint;
                    };

                    # libfprint-tod = inputs.fprintSurface.packages."${prev.system}".libfprint-tod;

                    # gnome-control-center = prev.gnome-control-center.overrideAttrs (oldAttrs: {
                    #   nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ final.pkg-config ];
                    #   buildInputs = oldAttrs.buildInputs ++ [ final.libfprint ];
                    # });
                  })

                  inputs.helium.overlays.default

                  # inputs.horizon.overlays.default
                ];
              })


              # Import the previous configuration.nix we used,
              # so the old configuration file still takes effect
              ./configs/configuration.nix
              ./configs/caelestia.nix #technically same as hyprland, but just in case I need to modify things
              # ./configs/cosmic.nix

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
