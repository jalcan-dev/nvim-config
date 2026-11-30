# nvim

Small, fast Neovim config. Random colorscheme on every startup (`:Colors` for another one).

**Needs:** Neovim >= 0.11, git, a C compiler (treesitter parsers), and optionally `fzf` and `ripgrep` (fuzzy finder).

## Install

Back up any existing config first, then clone to the config path.

Linux / macOS:

```sh
git clone https://github.com/jalcan-dev/nvim-config.git ~/.config/nvim
```

Windows (PowerShell):

```powershell
git clone https://github.com/jalcan-dev/nvim-config.git $env:LOCALAPPDATA\nvim
```

On Windows, run `git config --global core.longpaths true` once before the first launch (some plugins contain long filenames).

Start `nvim`: plugins install automatically on first launch.

## Layout

| File | Purpose |
|------|---------|
| `init.lua` | bootstrap lazy.nvim, load modules |
| `lua/plugins.lua` | plugin list |
| `lua/lsp.lua` | LSP servers (enabled only if installed) |
| `lua/colorscheme.lua` | random colorscheme picker |
| `lua/options.lua`, `lua/keymaps.lua` | settings and mappings |

## Language servers

Install whichever you need; they are enabled automatically when found on PATH:
`lua-language-server`, `pyright`, `ruff`, `typescript-language-server`, `gopls`, `clangd`, `bash-language-server`, `rust-analyzer`.
