return {
    {
	'neovim/nvim-lspconfig',
	lazy = false,
    },
    {
	'mason-org/mason.nvim',
	opts = {},
    },
    {
	'mason-org/mason-lspconfig.nvim',
	opts = {
	    ensure_installed = require("config.vars").ensure_lsps,
	    automatic_enable = false,
	},
    },

    {
	'saghen/blink.cmp',
	dependencies = {
	    "rafamadriz/friendly-snippets"
	},
	version = "1.*",
	opts = {
	    keymap = {
		preset = "enter",
	    },
	    appearance = {
		nerd_font_variant = "mono"
	    },
	    completion = {
		documentation = {
		    auto_show = true,
		    auto_show_delay_ms = 500
		},
		ghost_text = {
		    enabled = false
		}
	    },
	    sources = {
		default = {
		    "lsp",
		    "path",
		    "snippets",
		    "buffer",
		}
	    },
	    snippets = {
		preset = "default"
	    }
	}
    },

    {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
	    {
		"<leader>fmt",
		function ()
		    require("conform").format({ async = true })
		end,
		mode = "n",
		desc = "Format buffer",
	    }
	},
	opts = {
	    formatters_by_ft = {
		lua = { "stylua" },
		rust = { "rustfmt" },
	    }
	}
    }
}
