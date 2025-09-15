# dotfiles

## [rsync](https://rsync.samba.org/)

```sh
sh sync.sh
sh pull-nvim.sh
```

## editor

- neovim >= 0.9.0 (built with luajit)
- Git >= 2.19.0 (partial clones support)
- nerd font >= v3.0 for icons
- lazygit (optional)
- c compiler for [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter#requirements)
- curl for blink.cmp (completion engine)
- for fzf-lua (optional)
  - fzf: fzf (v0.25.1 or greater)
  - live grep: ripgrep
  - find files: fd
- terminal that support true color and undercurl
  - kitty
  - wezterm
  - alacritty
  - iterm2
