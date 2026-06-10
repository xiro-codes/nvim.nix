{ pkgs, config, lib, ... }: {
  plugins = {
    lsp.servers.elp.enable = true;
    conform-nvim.settings.formatters_by_ft.erlang = [ "rebar3_format" ];
  };
}
