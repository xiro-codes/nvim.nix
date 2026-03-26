{ pkgs, config, lib, ... }: {
  plugins = {
    rustaceanvim = {
      enable = true;
      settings.server.default_settings = {
        checkOnSave = true;
        check.command = "clippy";
        procMacro.enable = true;
        inlayHints.enable = true;
      };
    };
    conform-nvim = {
      settings.formatters_by_ft = {
        python = [ "ruff_format" "ruff_organize_imports" ];
        rust = [ "rustfmt" ];
      };
    };
    lsp.servers = {
      basedpyright.enable = true;
      ruff.enable = true;
    };
  };
}
