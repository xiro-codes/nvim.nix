{ pkgs, config, lib, ... }: {
  imports = [
    ./plugins.nix
    ./options.nix
  ];
  keymaps = import ./keymaps.nix {};
  plugins.alpha = import ./dashboard.nix {};
}