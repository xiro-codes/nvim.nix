{ pkgs, config, lib, ... }: {
  plugins = {
    conform-nvim = {
      settings.formatters_by_ft = {
        python = [ "ruff_format" "ruff_organize_imports" ];
      };
    };
    lsp.servers = {
      basedpyright.enable = true;
      ruff.enable = true;
    };
  };
}
