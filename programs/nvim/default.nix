{ config, lib, pkgs, ... }:

{
  programs.neovim = {
    environment.systemPackages = with pkgs; [
      vimPlugins.LazyVim
    ];
  }

  programs.neovim = {
  enable = true;
  defaultEditor = true;
  viAlias = true;
  vimAlias = true;
    configure = {
    customRC = ''
      let mapleader = "\<Space>"
      lua << EOF
      ${builtins.readFile /home/salad/.config/nvim/init.lua}
      ${builtins.readFile /home/salad/.config/nvim/lua/config/lazy.lua}
      ${builtins.readFile /home/salad/.config/nvim/lua/config/keymaps.lua}
      ${builtins.readFile /home/salad/.config/nvim/lua/config/autocmds.lua}
      EOF
      '';
    };
  };
}
