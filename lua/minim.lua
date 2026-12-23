local theme
local palette

theme = require("colors.kanagawa.theme")
palette = require("colors.kanagawa.palette")
local has_devicons, devicons = pcall(require, "nvim-web-devicons")
local static = {}

local custom_icons = {
	mode = "",
	git_branch = "",
	error = " ",
	warn = " ",
	info = " ",
	hint = " ",
	added = " ",
	modified = "󰝤 ",
	modified_simple = "~ ",
	removed = " ",
	lock = "",
	touched = "●",
	lsp = " ",
	formatter = " ",
}

local get_ftype_icon = function()
	local full_filename = vim.api.nvim_buf_get_name(0)
	local filename = vim.fn.fnamemodify(full_filename, ":t")
	local extension = vim.fn.fnamemodify(filename, ":e")
	static.ftype_icon, static.ftype_icon_color = devicons.get_icon_color(filename, extension, { default = true })
	return static.ftype_icon and static.ftype_icon .. ""
end

local condition = {
	is_buf_empty = function()
		return vim.fn.empty(vim.fn.expand("%:t")) ~= 1
	end,
	is_git_repo = function()
		local filepath = vim.fn.expand("%:p:h")
		local gitdir = vim.fn.finddir(".git", filepath .. ";")
		return gitdir and #gitdir > 0 and #gitdir < #filepath
	end,
}

local mode_colors = {
	n = palette.dragonRed,
	no = palette.dragonRed,
	cv = palette.dragonRed,
	ce = palette.dragonRed,
	["!"] = palette.dragonRed,
	t = palette.dragonRed,
	i = palette.dragonGreen,
	v = palette.dragonBlue,
	[""] = palette.dragonBlue,
	V = palette.dragonBlue,
	c = palette.dragonAqua,
	s = palette.dragonOrange,
	S = palette.dragonOrange,
	[""] = palette.dragonOrange,
	ic = palette.dragonYellow,
	R = palette.dragonViolet,
	Rv = palette.dragonViolet,
	r = palette.dragonTeal,
	rm = palette.dragonTeal,
	["r?"] = palette.dragonTeal,
}

local config = {
	options = {
		component_separators = "",
		section_separators = "",
		always_divide_middle = true,
		theme = {
			normal = { c = { fg = theme.ui.fg, bg = "NONE", gui = "bold" } },
			inactive = { c = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 } },
		},
	},
	sections = {
		lualine_a = {},
		lualine_b = {},
		lualine_c = {},
		lualine_x = {},
		lualine_y = {},
		lualine_z = {},
	},
	inactive_sections = {
		lualine_a = { "filename" },
		lualine_b = { "location" },
		lualine_c = {},
		lualine_x = {},
		lualine_y = {},
		lualine_z = {},
	},
}

local status_c = function(component)
	table.insert(config.sections.lualine_c, component)
end
local status_x = function(component)
	table.insert(config.sections.lualine_x, component)
end

status_c({
	function()
		return "| "
	end,
	color = { fg = palette.dragonWhite },
	padding = { left = 0 },
})

status_c({

	function()
		return custom_icons.mode
	end,
	color = function()
		return { fg = mode_colors[vim.fn.mode()] }
	end,
	padding = { right = 1 },
})

status_c({
	function()
		if has_devicons then
			return get_ftype_icon()
		end
	end,
	cond = condition.is_buf_empty,
	color = function()
		return { fg = static.ftype_icon_color }
	end,
	padding = { left = 1, right = 0 },
})

status_c({
	"filename",
	cond = condition.is_buf_empty,
	path = 0,
	color = { fg = palette.dragonAqua },
	symbols = {
		modified = custom_icons.touched,
		readonly = custom_icons.lock,
		unnamed = "[No Name]",
		newfile = "[New]",
	},
})

status_c({
	function()
		return "%="
	end,
})

status_x({
	"diff",
	cond = condition.is_git_repo,
	source = function()
		local gitsigns = vim.b.gitsigns_status_dict
		if gitsigns then
			return { added = gitsigns.added, modified = gitsigns.changed, removed = gitsigns.removed }
		end
	end,
	symbols = {
		added = custom_icons.added,
		modified = custom_icons.modified_simple,
		removed = custom_icons.removed,
	},
	colored = true,
	diff_color = {
		added = { fg = theme.vcs.added },
		modified = { fg = theme.vcs.changed },
		removed = { fg = theme.vcs.removed },
	},
})

status_x({
	"diagnostics",
	sources = { "nvim_diagnostic" },
	symbols = {
		error = custom_icons.error,
		warn = custom_icons.warn,
		info = custom_icons.info,
		hint = custom_icons.hint,
	},
	diagnostics_color = {
		error = { fg = theme.diag.error },
		warn = { fg = theme.diag.warning },
		info = { fg = theme.diag.info },
		hint = { fg = theme.diag.hint },
	},
})

status_x({ "branch", icon = custom_icons.git_branch, color = { fg = palette.dragonViolet } })
status_x({ "encoding", color = { fg = palette.dragonYellow }, padding = { left = 1, right = 1 } })
status_x({ "location", color = { fg = palette.dragonGreen }, padding = { left = 1, right = 1 } })
status_x({
	function()
		return " |"
	end,
	color = { fg = palette.dragonWhite },
	padding = { right = 0 },
})
status_x({
	function()
		local clients = vim.lsp.get_clients({ bufnr = 0 })
		if #clients == 0 then
			return ""
		end
		local names = {}
		for _, client in ipairs(clients) do
			table.insert(names, client.name)
		end
		return custom_icons.lsp .. table.concat(names, ",")
	end,
	cond = condition.is_buf_empty,
	color = { fg = palette.dragonTeal },
	padding = { left = 1, right = 1 },
})
status_x({
	function()
		local ok, conform = pcall(require, "conform")
		if not ok then
			return ""
		end
		local formatters, lsp_fallback = conform.list_formatters_to_run(0)
		local names = {}
		for _, formatter in ipairs(formatters) do
			table.insert(names, formatter.name)
		end

		if #names == 0 then
			return lsp_fallback and (custom_icons.formatter .. "lsp") or ""
		end
		return custom_icons.formatter .. table.concat(names, ",")
	end,
	cond = condition.is_buf_empty,
	color = { fg = palette.dragonOrange },
	padding = { left = 1, right = 1 },
})
return config
