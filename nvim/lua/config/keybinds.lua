return {
    leader = " ",
    binds = {
	{ mode = "n", bind = "<leader>cd", cmd = "<cmd>Ex<cr>", desc = "Netrw" },
	{ mode = "n", bind = "<leader>lz", cmd = "<cmd>Lazy<cr>", desc = "Open lazy menu" },
	{ mode = "n", bind = "<leader>lct", cmd = function ()
	    local lang = vim.fn.input("Language:")
	    if lang ~= "" then
	    	vim.treesitter.start(0, lang)
		vim.notify("Selected language "..lang, vim.log.levels.INFO)
	    end
	end, desc = "Set treesitter syntax" }
    }
}
