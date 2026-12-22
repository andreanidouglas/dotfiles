# Neovim Configuration

This configuration targets Neovim 0.11+ and uses lazy.nvim to install a small LSP setup.

## First launch

Install `git`, `curl`, and `unzip`. Language servers are installed through Mason; some servers need their language toolchain available (`go`, `node`, Python, or Rust via `rustup`).
Telescope's live grep picker also requires `ripgrep`.

Start Neovim and run:

```vim
:Lazy sync
:Mason
```

Mason installs `bashls`, `clangd`, `gopls`, `lua_ls`, `pyright`, `rust_analyzer`, and `ts_ls`. DAP installs `codelldb`, `debugpy`, `delve`, and `js-debug-adapter`.

## Shortcuts

| Keys | Action |
| --- | --- |
| `gd` / `gr` / `K` | Definition / references / hover (when an LSP is attached) |
| `<Space>rn` / `<Space>ca` | Rename symbol / code action |
| `<Space>uh` | Toggle inlay hints for the current buffer |
| `<Space>ff` / `<Space>fb` | Find files / list buffers |
| `<Space>fg` / `<Space>fc` | Search text / list Neovim commands |
| `<F5>` / `<F10>` / `<F11>` / `<F12>` | Continue / step over / step into / step out |
| `<Space>db` / `<Space>du` / `<Space>dr` | Toggle breakpoint / DAP UI / debug REPL |
| `<Shift-h>` / `<Shift-l>` | Previous / next buffer |
| `<C-h/j/k/l>` | Move between windows |

Formatting runs on save by default. Set `vim.g.disable_autoformat = true` or `vim.b.disable_autoformat = true` to disable it globally or for one buffer.
