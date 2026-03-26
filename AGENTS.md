# Nixvim Configuration Flake - Agent Guide

This repository contains a Neovim configuration built using [Nixvim](https://github.com/nix-community/nixvim). It uses Nix to declaratively define Neovim plugins, options, and keymaps.

## Architecture & Structure

- **`flake.nix`**: The entry point. Uses `flake-parts` to define system-specific outputs. It creates several Neovim packages using `makeNixvimWithModule` by passing modules defined in the `modules/` directory.
- **`modules/`**: Contains the Nix modules for configuration.
  - **`base.nix`**: The foundational Nixvim configuration (basic options, `treesitter`, `neo-tree`, `toggleterm`, `cmp`, `conform-nvim`, `lsp`).
  - **`python.nix`**: Pure Python-specific Neovim configuration (imports `base.nix`).
  - **`python-rust.nix`**: A special case configuration for developing Python modules with Rust (includes Rust tools like `rustaceanvim` along with Python setup, imports `base.nix`).
  - **`system.nix`**: A comprehensive configuration that aggregates `plugins.nix`, `options.nix`, `keymaps.nix`, and `dashboard.nix` (imports `base.nix`).
  - **`default.nix`**: A **Home Manager** module (`options.local.nixvim`) to easily integrate this Nixvim configuration into a user's `home.nix`.

## Essential Commands

To build and run the configurations locally:

- **Run the default configuration**:
  `nix run .#default` (or simply `nix run .`)

- **Run the pure Python configuration**:
  `nix run .#python`

- **Run the Python with Rust configuration**:
  `nix run .#python-rust`

- **Run the system configuration**:
  `nix run .#system-nvim`

- **Build without running**:
  `nix build .#<package-name>` (e.g., `nix build .#system-nvim`)
  The resulting executable will be available at `./result/bin/nvim`.

## Development Conventions

- **Use Nixvim Modules**: Prefer using Nixvim's native structured configuration over raw lua scripts.
  - E.g., Use `plugins.treesitter.enable = true;` instead of injecting lua to load `nvim-treesitter`.
  - Set vim options in the `opts` attribute set (e.g., `opts.expandtab = true;`).
  - Define keymaps in the `keymaps` list.
- **Home Manager Integration**: If adding new top-level toggles (like the existing `config.local.nixvim.rust`), they should be added to `options.local.nixvim` inside `modules/default.nix`.
- **Formatting**: The codebase appears to use `nixpkgs-fmt` (referenced in `default.nix`). Run standard nix formatters if editing Nix code.
