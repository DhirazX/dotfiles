# dotfiles

My configs, symlinked into `~/.config`.

| Folder   | What                                      |
| -------- | ----------------------------------------- |
| `nvim/`  | Neovim, with plugins managed by lazy.nvim |
| `kitty/` | Kitty terminal                            |

## Setup

Back up any existing `~/.config/nvim` and `~/.config/kitty` first, then:

```sh
git clone https://github.com/DhirazX/dotfiles.git ~/dotfiles
ln -s ~/dotfiles/nvim ~/.config/nvim
ln -s ~/dotfiles/kitty ~/.config/kitty
```

Open `nvim` once and it installs its plugins.

## Needs

- Neovim, git, make, a C compiler, ripgrep
- kitty and fish
- FantasqueSansM Nerd Font

## Neovim layout

```
nvim/
├── init.lua            # loads everything below
└── lua/user/
    ├── options.lua
    ├── key.lua
    ├── autocmds.lua
    └── plugins/        # one file per job: ui, editor, finder, lsp, ...
```

Leader is `Space`. Press it and wait to see the available keys.
