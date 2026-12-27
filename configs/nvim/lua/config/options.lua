-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- No smooth scroll / animations: they flicker over tmux and ssh
vim.g.snacks_animate = false

-- Enable text wrapping
vim.opt.wrap = true
vim.opt.linebreak = true -- Break lines at word boundaries

-- Disable netrw (vim's built-in file explorer)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- No plugin here needs the Python provider (that Python has no pynvim, so it errored).
-- Python LSP is separate and unaffected.
vim.g.loaded_python3_provider = 0

vim.g.autoformat = true
