return {
    leader = " ",
    binds = {
	{ mode = "n", bind = "<leader>cd", cmd = vim.cmd.Ex, desc = "Netrw" },
	{ mode = "n", bind = "<leader>lz", cmd = ":Lazy<CR>", desc = "Open lazy menu" },
    }
}
