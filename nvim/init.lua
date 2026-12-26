-- Config files
require('config.options')

-- Keybinds
local binds = require('config.keybinds')
if binds.leader ~= nil then
    vim.g.mapleader = binds.leader
else
    vim.g.mapleader = " "
end

for _, b in ipairs(binds.binds) do
    vim.keymap.set(b.mode, b.bind, b.cmd, { desc = b.desc })
end

-- Lazy
require('config.lazy')

-- LSP
local vars = require('config.vars')

vim.lsp.config['nixd'] = {
    cmd = { 'nixd' },
    cmd_env = vim.uv.getuid() == 0 and { NIX_REMOTE = 'daemon' } or nil,
    filetypes = { 'nix' },
    root_markers = { 'flake.nix', 'default.nix', '.git' },
    capabilities = caps,
    settings = {
        nixd = {
            formatting = {
                command = { "alejandra" }
            }
        }
    }
}

vim.lsp.enable(vars.ensure_lsps)

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
	local opts = { buffer = event.buf }

	vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts, { desc = "Go to definition" })
	vim.keymap.set("n", "g.", vim.lsp.buf.code_action, opts, { desc = "Code actions" })
    end
})

vim.diagnostic.config {
    virtual_text = {
	spacing = "2",
	prefix = "󰝤",
    },
    signs = true,
    underline = true,
    severity_sort = true,
}

vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*",
    callback = function(args)
	require("conform").format({ bufnr = args.buf })
    end
})

vim.cmd.colorscheme("catppuccin-mocha")
-- vim.cmd.colorscheme("tokyonight")
-- vim.cmd.colorscheme("kanagawa")
