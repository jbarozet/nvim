# Configuration based on Neovim 0.12

Neovim 0.12 introduces a significant new feature: a **built-in plugin manager** under `vim.pack`.

On Linux/macOS, the configuration directory for nvim is located at ~/.config/nvim.
It’s also called the runtimepath, the nvim will read ~/.config/nvim/init.lua when it starts up.

Neovim's runtime system automatically sources every .lua file found in a `plugin/` directory that lives anywhere on the runtimepath.
My config root (`~/.config/nvim`) is always on the runtimepath, so `~/.config/nvim/plugin/\*.lua` gets sourced at startup without any manual wiring.

The load order is:

1. init.lua runs first (loading options, keymaps, lsp)
2. Neovim then automatically sources all files under plugin/ after init.lua completes

## LSP

Since Neovim v0.11, vim.lsp.config and vim.lsp.enable allow configuring LSP servers natively without any third-party plugin. However, I use a small stack on top to automate tool installation:

- nvim-lspconfig — pre-built launch configurations (cmd, filetypes, root detection) for 100+ servers
- mason.nvim — UI and engine for downloading/installing language tools (servers, formatters, linters, DAPs) into a managed directory
- mason-lspconfig.nvim — installs and enables only the servers listed in `lua/lsp.lua`
- mason-tool-installer.nvim — installs Prettier, StyLua, Ruff, and Typstyle (for Typst)

Conform formats on save and via `<leader>cf`, falling back to an attached LSP when no external formatter is available. Ruff is used for Python formatting, not lint diagnostics.

## Tree-sitter and first launch

After installing Neovim and letting `vim.pack` fetch the plugins, run `:TSInstallConfig` to install the configured parsers. This requires `tree-sitter` CLI 0.26.1 or newer (`brew install tree-sitter-cli` on macOS), a C compiler, `curl`, and `tar`. Reopen buffers after installation to activate highlighting and folds. Run `:TSUpdate` after updating `nvim-treesitter`.

## Editor behavior

- Neovim checks for external file changes when it regains focus or you leave Terminal mode.
- Swap files are enabled for crash recovery, separately from persistent undo.
- Set `NVIM_DISABLE_UI2=1` before launching Neovim to turn off the experimental UI.

## Markdown

Markdown files have two complementary viewing modes:

- [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) renders headings, lists, checkboxes, tables, code blocks, links, and callouts directly inside Neovim. Rendering is enabled by default in normal mode and the source remains visible while editing.
- [live-preview.nvim](https://github.com/brianhuster/live-preview.nvim) opens a browser preview with live updates, synchronized scrolling, Mermaid diagrams, KaTeX math, and syntax-highlighted code blocks. It runs in Lua and does not require Node.js or Python.

Keymaps:

- `<leader>mr` — toggle in-buffer rendering for the current Markdown buffer
- `<leader>mp` — start the browser preview for the current file
- `<leader>mc` — stop the preview server for the current filetype

In Markdown buffers, these use `:LivePreview start` and `:LivePreview close`. In Typst (`.typ`) buffers, the same shortcuts use `tinymist preview` and update the preview when you save. Save a new Typst file before starting the preview. Both servers listen on localhost.

On macOS, `<leader>ms` runs `typst watch` in a terminal split and opens the generated PDF in Skim. The PDF is written next to the saved Typst file and rebuilt when you save. Close the terminal buffer with `:bdelete!` to stop watching.

## Git integration

- Gitsigns shows added, changed, and removed lines in the signcolumn. Use `:Gitsigns preview_hunk` or `:Gitsigns blame_line` for details about the current line.
- `<leader>cg` opens LazyGit (requires the `lazygit` executable).
- `<leader>gf` finds tracked Git files, and `<leader>ga` opens the Git branch picker.
