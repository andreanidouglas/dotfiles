# Neovim Configuration

This configuration targets Neovim 0.11+ and bootstraps [lazy.nvim](https://github.com/folke/lazy.nvim) on first launch.

## First launch

Install `git`, `curl`, `unzip`, `ripgrep`, and `fd`. The Telescope native fuzzy finder also needs a C compiler and `make`. Language servers, formatters, and debug adapters are installed through Mason; some packages need their language toolchain available (`go`, `npm`, Python, or Rust via `rustup`).

Start Neovim and run:

```vim
:Lazy sync
:Mason
:TSUpdate
```

Mason installs `gopls`, `basedpyright`, `ruff`, `ts_ls`, `rust_analyzer`, `clangd`, and `lua_ls`, along with the configured formatters. Rust formatting uses `rustfmt` from the Rust toolchain; install it with `rustup component add rustfmt` if needed.

The DAP setup installs `codelldb` for Rust/C/C++, `debugpy` for Python, `delve` for Go, and `js-debug-adapter` for JavaScript/TypeScript. Build C/C++ binaries before launching the debugger. For Rust, run `cargo build` first; the launch prompt starts in `target/debug/`.

## Shortcuts

| Keys | Action |
| --- | --- |
| `<Space>ff` / `<Space>fg` | Find files / live grep |
| `<Space>e` | Browse files with Oil |
| `gd` / `gr` / `K` | Definition / references / hover (when an LSP is attached) |
| `<Space>rn` / `<Space>ca` | Rename symbol / code action |
| `<Space>uh` | Toggle inlay hints for the current buffer |
| `<Space>fm` | Format buffer |
| `<F5>` / `<F10>` / `<F11>` / `<F12>` | Continue / step over / step into / step out |
| `<Space>db` / `<Space>dB` | Toggle breakpoint / set conditional breakpoint |
| `<Space>du` / `<Space>dr` | Toggle DAP UI / toggle debug REPL |
| `<Space>dl` | Run last debug configuration |
| `<Space>dt` | Debug nearest Go test |
| `<Space>xx` | Toggle diagnostics list |
| `<Shift-h>` / `<Shift-l>` | Previous / next buffer |
| `<C-h/j/k/l>` | Move between windows |

Formatting runs on save by default. Set `vim.g.disable_autoformat = true` or `vim.b.disable_autoformat = true` to disable it globally or for one buffer.
