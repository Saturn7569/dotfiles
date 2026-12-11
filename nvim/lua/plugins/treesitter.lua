return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
	local configs = require("nvim-treesitter")
	configs.setup({
	    highlight = { enable = true },
	    indent = { enable = true },
	    autotage = { enable = true },
	    --auto_install = false,
	})
	configs.install {
	    "lua", "rust", "zig", "c",
	}
    end
}
