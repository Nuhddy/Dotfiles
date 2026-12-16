{
  self,
  inputs,
  ...
}: {
  flake.modules.homeManager.neovim = {config, pkgs, ...}: {
    home.packages = with pkgs; [
      neovim
      ripgrep
      gcc
      tree-sitter

      stylua
      alejandra
      black
      typstyle
      fantomas
      astyle
      qt6.qtdeclarative

      lua-language-server
      pyright
      java-language-server
    ];

    xdg.configFile.nvim.source = (import ../../lib/symlink-config.nix {inherit config;}) "nvim";
  };
}
