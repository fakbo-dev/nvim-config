return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	main = "nvim-treesitter",
	build = ":TSUpdate",
	init = function()
		vim.api.nvim_create_autocmd("FileType", {
			callback = function()
				-- Enable treesitter highlighting and disable regex syntax
				pcall(vim.treesitter.start)
				-- Enable treesitter-based indentation
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
		local ensureInstalled = {
			"lua",
			"python",
			"javascript",
			"typescript",
			"vimdoc",
			"vim",
			"regex",
			"terraform",
			"sql",
			"dockerfile",
			"toml",
			"json",
			"java",
			"groovy",
			"go",
			"gitignore",
			"graphql",
			"yaml",
			"make",
			"cmake",
			"markdown",
			"markdown_inline",
			"bash",
			"tsx",
			"css",
			"html",
			"rust",
			"kotlin",
			"cpp",
		}
		local alreadyInstalled = require("nvim-treesitter.config").get_installed("parsers")
		local parsersToInstall = vim.iter(ensureInstalled)
			:filter(function(parser)
				return not vim.tbl_contains(alreadyInstalled, parser)
			end)
			:totable()
		if #parsersToInstall > 0 then
			vim.schedule(function()
				require("nvim-treesitter").install(parsersToInstall)
			end)
		end
	end,
}
