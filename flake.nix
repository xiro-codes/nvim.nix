{
  description = "Nixvim Configuration Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    nixvim = {
      url = "github:nix-community/nixvim/nixos-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = { self, nixpkgs, nixvim, flake-parts, ... }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" "aarch64-linux" ];

      perSystem = { pkgs, system, ... }: {
        packages = {
          default = nixvim.legacyPackages.${system}.makeNixvimWithModule {
            inherit pkgs;
            module = self.nixvimModules.default;
          };

          python = nixvim.legacyPackages.${system}.makeNixvimWithModule {
            inherit pkgs;
            module = self.nixvimModules.python;
          };

          python-rust = nixvim.legacyPackages.${system}.makeNixvimWithModule {
            inherit pkgs;
            module = self.nixvimModules.python-rust;
          };

          system-nvim = nixvim.legacyPackages.${system}.makeNixvimWithModule {
            inherit pkgs;
            module = self.nixvimModules.system;
          };

          erlang = nixvim.legacyPackages.${system}.makeNixvimWithModule {
            inherit pkgs;
            module = self.nixvimModules.erlang;
          };
        };
      };

      flake = {
        nixosModules.default = import ./modules/nixos.nix { inherit self; };

        nixvimModules = rec {
          default = {
            imports = [ ./modules/base.nix ];
          };

          python = {
            imports = [ default ./modules/python.nix ];
          };

          python-rust = {
            imports = [ default ./modules/python-rust.nix ];
          };

          system = {
            imports = [ default ./modules/system.nix ];
          };

          erlang = {
            imports = [ default ./modules/erlang.nix ];
          };
        };
      };
    };
}
