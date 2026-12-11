return {
    {
	'windwp/nvim-autopairs',
	event = "InsertEnter",
	config = true,
    },

    {
	'folke/which-key.nvim',
	event = "VeryLazy",
    },

    {
	'folke/noice.nvim',
	dependencies = {
	    "MunifTanjim/nui.nvim",
	    "rcarriga/nvim-notify",
	},
	event = "VeryLazy",
	opts = {
	    enabled = true,
	    view = "cmdline_popup",
	}
    },

    {
	'folke/snacks.nvim',
	lazy = false,
	priority = 1000,
	opts = {
	    dashboard = {
		enabled = true,
		preset = {
		    header = [[
b.             8     ,o888888o.  `8.`8888.      ,8'
888o.          8  . 8888     `88. `8.`8888.    ,8'
Y88888o.       8 ,8 8888       `8b `8.`8888.  ,8'
.`Y888888o.    8 88 8888        `8b `8.`8888.,8'
8o. `Y888888o. 8 88 8888         88  `8.`88888'
8`Y8o. `Y88888o8 88 8888         88  .88.`8888.
8   `Y8o. `Y8888 88 8888        ,8P .8'`8.`8888.
8      `Y8o. `Y8 `8 8888       ,8P .8'  `8.`8888.
8         `Y8o.`  ` 8888     ,88' .8'    `8.`8888.
8            `Yo     `8888888P'  .8'      `8.`8888.
		    ]],
		}
	    }
	}
    },

    {
	'akinsho/bufferline.nvim',
	event = "VeryLazy",
	keys = {
	    {"<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Go to next buffer"},
	},
	opts = {
	    options = {
		close_command = function(n) Snacks.bufdelete(n) end,
		right_mouse_command = function(n) Snacks.bufdelete(n) end,
		always_show_bufferline = false,
	    },
	},
    },

    {
	'stevearc/oil.nvim',
	opts = {},
	event = "VeryLazy",
	keys = {
	    {"<leader>co", "<cmd>Oil<cr>", desc = "Oil"}
	}
    },

    {
	'akinsho/toggleterm.nvim',
	opts = {},
	event = "VeryLazy",
	keys = {
	    {"<leader>gg", "<cmd>TermExec direction=float cmd=\"lazygit\"<cr>", desc = "ToggleTerm lazygit"},
	    {"<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>", desc = "ToggleTerm vertical"},
	    {"<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "ToggleTerm horizontal"},
	}
    }

	--    {
	-- 'norcalli/nvim-colorizer.lua',
	-- config = function ()
	--     require("colorizer").setup()
	-- end,
	--    },
}
