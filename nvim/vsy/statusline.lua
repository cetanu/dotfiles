local builtin = require("el.builtin")
local extensions = require("el.extensions")
local subscribe = require("el.subscribe")

vim.opt.laststatus = 3
vim.opt.showmode = false

-- Magus palette
local c = {
	bg = "#161016",
	bg_alt = "#221c22",
	bg_hl = "#2e282e",
	border = "#464046",
	comment = "#8b888b",
	fg_muted = "#a3a0a3",
	fg = "#a58da5",
	plum = "#dda0dd",
	purple = "#dc8add",
	red = "#f66151",
	green = "#f3b662",
	yellow = "#f8e45c",
	blueplum = "#eccbec",
	cyanogen = "#f1dfd0",
	brown = "#cdab8f",
}

local function setup_highlights()
	local hi = function(name, opts)
		vim.api.nvim_set_hl(0, name, opts)
	end

	hi("StatusLineModeNormal", { fg = c.bg, bg = c.plum, bold = true })
	hi("StatusLineModeInsert", { fg = c.bg, bg = c.green, bold = true })
	hi("StatusLineModeVisual", { fg = c.bg, bg = c.purple, bold = true })
	hi("StatusLineModeReplace", { fg = c.bg, bg = c.red, bold = true })
	hi("StatusLineModeCommand", { fg = c.bg, bg = c.yellow, bold = true })
	hi("StatusLineModeTerminal", { fg = c.bg, bg = c.cyanogen, bold = true })
	hi("StatusLineModeOther", { fg = c.bg, bg = c.brown, bold = true })

	hi("StatusLineSep", { fg = c.border, bg = c.bg_alt })
	hi("StatusLineMuted", { fg = c.fg_muted, bg = c.bg_alt })
	hi("StatusLineFile", { fg = c.blueplum, bg = c.bg_alt })
	hi("StatusLineModified", { fg = c.green, bg = c.bg_alt, bold = true })
	hi("StatusLineReadonly", { fg = c.red, bg = c.bg_alt })

	hi("StatusLineGitBranch", { fg = c.plum, bg = c.bg_alt })
	hi("StatusLineGitAdd", { fg = c.green, bg = c.bg_alt })
	hi("StatusLineGitChange", { fg = c.yellow, bg = c.bg_alt })
	hi("StatusLineGitDelete", { fg = c.red, bg = c.bg_alt })

	hi("StatusLineLspIcon", { fg = c.plum, bg = c.bg_alt })
	hi("StatusLineLsp", { fg = c.fg_muted, bg = c.bg_alt })
	hi("StatusLineSearch", { fg = c.yellow, bg = c.bg_alt })
	hi("StatusLineVenv", { fg = c.green, bg = c.bg_alt })

	hi("StatusLineDiagErr", { fg = c.red, bg = c.bg_alt })
	hi("StatusLineDiagWarn", { fg = c.yellow, bg = c.bg_alt })
	hi("StatusLineDiagInfo", { fg = c.cyanogen, bg = c.bg_alt })
	hi("StatusLineDiagHint", { fg = c.blueplum, bg = c.bg_alt })
end

setup_highlights()

local augroup = vim.api.nvim_create_augroup("vsy_statusline", { clear = true })

vim.api.nvim_create_autocmd("ColorScheme", {
	group = augroup,
	callback = setup_highlights,
})

vim.api.nvim_create_autocmd("User", {
	group = augroup,
	pattern = "GitSignsUpdate",
	callback = function()
		vim.cmd.redrawstatus()
	end,
})

local function hl(group, text)
	return string.format("%%#%s#%s%%#StatusLine#", group, text)
end

local SEP = hl("StatusLineSep", " │ ")

local mode_map = {
	["n"] = { "NORMAL", "StatusLineModeNormal" },
	["no"] = { "O-PENDING", "StatusLineModeNormal" },
	["nov"] = { "O-PENDING", "StatusLineModeNormal" },
	["noV"] = { "O-PENDING", "StatusLineModeNormal" },
	["no\22"] = { "O-PENDING", "StatusLineModeNormal" },
	["niI"] = { "NORMAL", "StatusLineModeNormal" },
	["niR"] = { "NORMAL", "StatusLineModeNormal" },
	["niV"] = { "NORMAL", "StatusLineModeNormal" },
	["v"] = { "VISUAL", "StatusLineModeVisual" },
	["V"] = { "V-LINE", "StatusLineModeVisual" },
	["\22"] = { "V-BLOCK", "StatusLineModeVisual" },
	["s"] = { "SELECT", "StatusLineModeOther" },
	["S"] = { "S-LINE", "StatusLineModeOther" },
	["\19"] = { "S-BLOCK", "StatusLineModeOther" },
	["i"] = { "INSERT", "StatusLineModeInsert" },
	["ic"] = { "INSERT", "StatusLineModeInsert" },
	["ix"] = { "INSERT", "StatusLineModeInsert" },
	["R"] = { "REPLACE", "StatusLineModeReplace" },
	["Rc"] = { "REPLACE", "StatusLineModeReplace" },
	["Rv"] = { "V-REPLACE", "StatusLineModeReplace" },
	["c"] = { "COMMAND", "StatusLineModeCommand" },
	["cv"] = { "EX", "StatusLineModeCommand" },
	["ce"] = { "EX", "StatusLineModeCommand" },
	["r"] = { "PROMPT", "StatusLineModeOther" },
	["rm"] = { "MORE", "StatusLineModeOther" },
	["r?"] = { "CONFIRM", "StatusLineModeOther" },
	["!"] = { "SHELL", "StatusLineModeTerminal" },
	["t"] = { "TERMINAL", "StatusLineModeTerminal" },
}

local function mode_segment()
	local code = vim.api.nvim_get_mode().mode
	local entry = mode_map[code] or { code:upper(), "StatusLineModeOther" }
	return hl(entry[2], " " .. entry[1] .. " ") .. " "
end

local function file_icon(_, buffer)
	local icon = extensions.file_icon(_, buffer)
	if not icon or icon == "" then
		return ""
	end
	return icon .. " "
end

local function file_flags(_, buffer)
	local flags = {}
	if vim.bo[buffer.bufnr].modified then
		table.insert(flags, hl("StatusLineModified", "●"))
	end
	if vim.bo[buffer.bufnr].readonly or not vim.bo[buffer.bufnr].modifiable then
		table.insert(flags, hl("StatusLineReadonly", "󰌾"))
	end
	if #flags == 0 then
		return ""
	end
	return " " .. table.concat(flags, " ")
end

local function git_segment(_, buffer)
	local dict = vim.b[buffer.bufnr].gitsigns_status_dict
	local branch = (dict and dict.head) or vim.b[buffer.bufnr].gitsigns_head
	if not branch or branch == "" then
		return ""
	end

	local parts = { hl("StatusLineGitBranch", " " .. branch) }
	if dict then
		if dict.added and dict.added > 0 then
			table.insert(parts, hl("StatusLineGitAdd", "+" .. dict.added))
		end
		if dict.changed and dict.changed > 0 then
			table.insert(parts, hl("StatusLineGitChange", "~" .. dict.changed))
		end
		if dict.removed and dict.removed > 0 then
			table.insert(parts, hl("StatusLineGitDelete", "-" .. dict.removed))
		end
	end

	return SEP .. table.concat(parts, " ")
end

local function diagnostics_segment(_, buffer)
	local counts = vim.diagnostic.count(buffer.bufnr)
	local items = {
		{ count = counts[vim.diagnostic.severity.ERROR] or 0, icon = " ", hl = "StatusLineDiagErr" },
		{ count = counts[vim.diagnostic.severity.WARN] or 0, icon = " ", hl = "StatusLineDiagWarn" },
		{ count = counts[vim.diagnostic.severity.INFO] or 0, icon = " ", hl = "StatusLineDiagInfo" },
		{ count = counts[vim.diagnostic.severity.HINT] or 0, icon = "󰌵 ", hl = "StatusLineDiagHint" },
	}

	local display = {}
	for _, item in ipairs(items) do
		if item.count > 0 then
			table.insert(display, hl(item.hl, item.icon .. item.count))
		end
	end

	if #display == 0 then
		return ""
	end
	return table.concat(display, " ") .. SEP
end

local function lsp_clients(_, buffer)
	local clients = vim.lsp.get_clients({ bufnr = buffer.bufnr })
	if #clients == 0 then
		return ""
	end

	local names = {}
	for _, client in ipairs(clients) do
		table.insert(names, client.name)
	end

	return hl("StatusLineLspIcon", " ") .. hl("StatusLineLsp", table.concat(names, ", ")) .. SEP
end

local function search_count()
	if vim.v.hlsearch == 0 then
		return ""
	end
	local ok, sc = pcall(vim.fn.searchcount, { recompute = 1, maxcount = 999 })
	if not ok or not sc or sc.total == 0 then
		return ""
	end
	local current = sc.incomplete == 1 and "?" or sc.current
	local total = sc.incomplete == 2 and (">" .. sc.maxcount) or sc.total
	return hl("StatusLineSearch", string.format("󰍉 %s/%s", current, total)) .. SEP
end

local function python_venv(_, buffer)
	if vim.bo[buffer.bufnr].filetype ~= "python" then
		return ""
	end

	local venv = nil
	local ok, pyenv = pcall(require, "python-env")
	if ok and pyenv.get_env_info then
		local info = pyenv.get_env_info()
		if info and info.virtual_env then
			venv = info.virtual_env
		end
	end
	venv = venv or vim.env.VIRTUAL_ENV or vim.env.CONDA_DEFAULT_ENV
	if not venv or venv == "" then
		return ""
	end

	local name = vim.fn.fnamemodify(venv, ":t")
	if name == ".venv" or name == "venv" then
		name = vim.fn.fnamemodify(venv, ":h:t")
	end

	return hl("StatusLineVenv", " " .. name) .. SEP
end

local function location_segment()
	return hl("StatusLineMuted", "%l:%c  %p%% ")
end

local generator = function()
	return {
		-- Left
		mode_segment,
		subscribe.buf_autocmd("el_file_icon", "BufRead", file_icon),
		"%#StatusLineFile#",
		builtin.file_relative,
		"%#StatusLine#",
		file_flags,
		git_segment,

		-- Spacer
		"%=",

		-- Right
		search_count,
		subscribe.buf_autocmd("el_buf_diagnostic", "DiagnosticChanged", diagnostics_segment),
		python_venv,
		subscribe.buf_autocmd("el_buf_lsp_name", { "LspAttach", "LspDetach" }, lsp_clients),
		location_segment,
	}
end

require("el").setup({ generator = generator })
