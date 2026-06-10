{ self }: { ... }: {
  nix.registry.nvim-nix.flake = self;
  nix.nixPath = [ "nvim-nix=${self}" ];
}
