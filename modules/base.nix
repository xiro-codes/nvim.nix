{ pkgs, config, lib, ... }: {
  opts = {
    number = true;
    relativenumber = true;
    shiftwidth = 2;
    tabstop = 2;
    expandtab = true;
    termguicolors = false;
  };
  
  keymaps = [
    { mode = "n"; key = "<C-n>"; action = "<cmd>Neotree toggle<CR>"; options.desc = "Toggle Neo Tree"; }
    { mode = "n"; key = "<C-t>"; action = "<cmd>ToggleTerm<CR>"; options.desc = "Toggle Terminal"; }
  ];

  plugins = {
    treesitter = {
      enable = true;
      settings.highlight.enable = true;
    };
    neo-tree.enable = true;
    toggleterm = {
      enable = true;
      settings = {
        open_mapping = "[[<C-t>]]";
        direction = "float";
        float_opts = {
          border = "curved";
          winblend = 3;
        };
        start_in_insert = true;
        terminal_mappings = true;
        insert_mappings = true;
      };
    };
    cmp = {
      enable = true;
      settings = {
        sources = [
          { name = "nvim_lsp"; }
          { name = "buffer"; }
          { name = "path"; }
        ];
      };
    };
    conform-nvim = {
      enable = true;
      settings = {
        format_on_save = { lspFallback = true; timeoutMs = 500; };
        formatters_by_ft = {
          "_" = [ "trim_whitespace" ];
        };
      };
    };
    lsp.enable = true;
  };
}
