return {
	{
		"folke/todo-comments.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {
			signs = true,
			keywords = {
				TODO = { icon = " ", color = "info" },
				HACK = { icon = " ", color = "warning" },
				WARN = { icon = " ", color = "WARN", alt = { "WARNING", "XXX" } },
				PERF = { icon = " ", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
				NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
				TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
			},
			colors = {
				error = { "#DC2626" },
				warning = { "#FBBF24" },
				WARN = { "#FFA500" },
				info = { "#2563EB" },
				hint = { "#10B981" },
				default = { "#7C3AED" },
				test = { "#FF00FF" },
			},
		},
	},
	{
		"norcalli/nvim-colorizer.lua",
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			require("colorizer").setup()
		end,
	},
	{
		"ecthelionvi/NeoColumn.nvim",
		opts = { always_on = true, bg_color = "#141414", fg_color = "#ffffff" },
	},
	{
		"tronikelis/ts-autotag.nvim",
		opts = {},
		event = "VeryLazy",
	},
	{
		"ficcdaf/ashen.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("ashen").setup({
				transparent = true,
			})
			-- vim.cmd("colorscheme ashen")
		end,
	},
	{
		"Aejkatappaja/cendre",
		lazy = false,
		priority = 1000,
		config = function()
			require("cendre").setup({
				background = "hard", -- "hard" | "medium" | "soft"
				italic_virtual_text = false,
				transparent = true,
			})
			vim.cmd("colorscheme cendre")
			vim.api.nvim_set_hl(0, "ColorColumn", { bg = "#080808" })
			vim.api.nvim_set_hl(0, "RenderMarkdownCode", { bg = "#080808" })
		end,
	},
}
