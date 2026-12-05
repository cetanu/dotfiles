-- magus.lua — Magus theme, based on Duckquill Dark + plum accent
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "magus"

local c = {
	bg = "#161016",
	bg_alt = "#221c22",
	bg_hl = "#2e282e",
	bg_accent = "#352335",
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

local hi = function(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- Editor UI
hi("Normal", { fg = c.fg, bg = c.bg })
hi("NormalFloat", { fg = c.fg, bg = c.bg_alt })
hi("FloatBorder", { fg = c.border, bg = c.bg_alt })
hi("Cursor", { fg = c.bg, bg = c.plum })
hi("CursorLine", { bg = c.bg_alt })
hi("CursorColumn", { bg = c.bg_alt })
hi("ColorColumn", { bg = c.bg_alt })
hi("LineNr", { fg = c.border })
hi("CursorLineNr", { fg = c.plum, bold = true })
hi("SignColumn", { bg = c.bg })
hi("VertSplit", { fg = c.border })
hi("WinSeparator", { fg = c.border })
hi("StatusLine", { fg = c.fg, bg = c.bg_alt })
hi("StatusLineNC", { fg = c.comment, bg = c.bg_alt })
hi("TabLine", { fg = c.fg_muted, bg = c.bg_alt })
hi("TabLineFill", { bg = c.bg })
hi("TabLineSel", { fg = c.bg, bg = c.plum, bold = true })
hi("Visual", { bg = c.bg_accent })
hi("Search", { fg = c.bg, bg = c.yellow })
hi("IncSearch", { fg = c.bg, bg = c.plum, bold = true })
hi("CurSearch", { fg = c.bg, bg = c.plum, bold = true })
hi("MatchParen", { fg = c.plum, bg = c.bg_hl, bold = true })
hi("Pmenu", { fg = c.fg, bg = c.bg_alt })
hi("PmenuSel", { fg = c.bg, bg = c.plum })
hi("PmenuSbar", { bg = c.bg_hl })
hi("PmenuThumb", { bg = c.comment })
hi("NonText", { fg = c.border })
hi("SpecialKey", { fg = c.border })
hi("Folded", { fg = c.fg_muted, bg = c.bg_alt })
hi("Directory", { fg = c.blueplum })
hi("Title", { fg = c.plum, bold = true })
hi("ErrorMsg", { fg = c.red, bold = true })
hi("WarningMsg", { fg = c.yellow, bold = true })
hi("MoreMsg", { fg = c.green })
hi("Question", { fg = c.cyanogen })

-- Standard Syntax
hi("Comment", { fg = c.comment, italic = true })
hi("Constant", { fg = c.brown })
hi("String", { fg = c.green })
hi("Character", { fg = c.green })
hi("Number", { fg = c.brown })
hi("Boolean", { fg = c.brown })
hi("Float", { fg = c.brown })
hi("Identifier", { fg = c.fg })
hi("Function", { fg = c.blueplum })
hi("Statement", { fg = c.plum })
hi("Conditional", { fg = c.plum })
hi("Repeat", { fg = c.plum })
hi("Label", { fg = c.plum })
hi("Operator", { fg = c.fg_muted })
hi("Keyword", { fg = c.plum })
hi("Exception", { fg = c.red })
hi("PreProc", { fg = c.purple })
hi("Include", { fg = c.plum })
hi("Define", { fg = c.purple })
hi("Macro", { fg = c.purple })
hi("Type", { fg = c.cyanogen })
hi("StorageClass", { fg = c.plum })
hi("Structure", { fg = c.cyanogen })
hi("Typedef", { fg = c.cyanogen })
hi("Special", { fg = c.yellow })
hi("Delimiter", { fg = c.fg_muted })
hi("Underlined", { fg = c.blueplum, underline = true })
hi("Error", { fg = c.red, bold = true })
hi("Todo", { fg = c.bg, bg = c.yellow, bold = true })

-- Treesitter
hi("@variable", { fg = c.fg })
hi("@variable.builtin", { fg = c.red })
hi("@variable.parameter", { fg = c.fg_muted })
hi("@variable.member", { fg = c.fg })
hi("@property", { fg = c.fg })
hi("@field", { fg = c.fg })
hi("@module", { fg = c.cyanogen })
hi("@constant", { fg = c.brown })
hi("@constant.builtin", { fg = c.brown })
hi("@constant.macro", { fg = c.purple })
hi("@string", { fg = c.green })
hi("@string.escape", { fg = c.yellow })
hi("@number", { fg = c.brown })
hi("@boolean", { fg = c.brown })
hi("@function", { fg = c.blueplum })
hi("@function.builtin", { fg = c.cyanogen })
hi("@function.call", { fg = c.blueplum })
hi("@function.macro", { fg = c.purple })
hi("@function.method", { fg = c.blueplum })
hi("@function.method.call", { fg = c.blueplum })
hi("@method", { fg = c.blueplum })
hi("@keyword", { fg = c.plum })
hi("@keyword.return", { fg = c.plum })
hi("@keyword.operator", { fg = c.plum })
hi("@keyword.conditional", { fg = c.plum })
hi("@keyword.repeat", { fg = c.plum })
hi("@keyword.function", { fg = c.plum })
hi("@operator", { fg = c.fg_muted })
hi("@type", { fg = c.cyanogen })
hi("@type.builtin", { fg = c.cyanogen })
hi("@punctuation.bracket", { fg = c.fg_muted })
hi("@punctuation.delimiter", { fg = c.fg_muted })
hi("@punctuation.special", { fg = c.purple })
hi("@tag", { fg = c.plum })
hi("@tag.attribute", { fg = c.blueplum })
hi("@tag.delimiter", { fg = c.fg_muted })
hi("@comment", { link = "Comment" })

-- LSP Semantic Tokens
hi("@lsp.type.namespace", { link = "@module" })
hi("@lsp.type.type", { link = "@type" })
hi("@lsp.type.class", { link = "@type" })
hi("@lsp.type.enum", { link = "@type" })
hi("@lsp.type.interface", { link = "@type" })
hi("@lsp.type.struct", { link = "@type" })
hi("@lsp.type.typeParameter", { link = "@type" })
hi("@lsp.type.parameter", { link = "@variable.parameter" })
hi("@lsp.type.variable", { link = "@variable" })
hi("@lsp.type.property", { link = "@property" })
hi("@lsp.type.enumMember", { link = "@constant" })
hi("@lsp.type.const", { link = "@constant" })
hi("@lsp.type.function", { link = "@function" })
hi("@lsp.type.method", { link = "@function.method" })
hi("@lsp.type.macro", { link = "@function.macro" })
hi("@lsp.type.keyword", { link = "@keyword" })
hi("@lsp.type.comment", { link = "@comment" })
hi("@lsp.type.string", { link = "@string" })
hi("@lsp.type.number", { link = "@number" })
hi("@lsp.type.boolean", { link = "@boolean" })
hi("@lsp.type.operator", { link = "@operator" })
hi("@lsp.type.punctuation", { link = "@punctuation.delimiter" })
hi("@lsp.type.formatSpecifier", { link = "@punctuation.special" })
hi("@lsp.type.unresolvedReference", { fg = c.red })
hi("@lsp.typemod.variable.constant", { link = "@constant" })
hi("@lsp.typemod.variable.static", { link = "@constant" })

-- Diagnostics
hi("DiagnosticError", { fg = c.red })
hi("DiagnosticWarn", { fg = c.yellow })
hi("DiagnosticInfo", { fg = c.blueplum })
hi("DiagnosticHint", { fg = c.cyanogen })
hi("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hi("DiagnosticUnderlineWarn", { undercurl = true, sp = c.yellow })
hi("DiagnosticUnderlineInfo", { undercurl = true, sp = c.blueplum })
hi("DiagnosticUnderlineHint", { undercurl = true, sp = c.cyanogen })

-- Diff & Git
hi("DiffAdd", { bg = "#1c2b21" })
hi("DiffChange", { bg = "#1d2530" })
hi("DiffDelete", { fg = c.red, bg = "#2e1a1c" })
hi("DiffText", { bg = "#2a394a" })
hi("GitSignsAdd", { fg = c.green })
hi("GitSignsChange", { fg = c.blueplum })
hi("GitSignsDelete", { fg = c.red })

-- Terminal colors
vim.g.terminal_color_0 = c.bg_alt
vim.g.terminal_color_1 = c.red
vim.g.terminal_color_2 = c.green
vim.g.terminal_color_3 = c.yellow
vim.g.terminal_color_4 = c.blueplum
vim.g.terminal_color_5 = c.purple
vim.g.terminal_color_6 = c.cyanogen
vim.g.terminal_color_7 = "#d8d4d8"
vim.g.terminal_color_8 = "#5c545c"
vim.g.terminal_color_9 = "#ff8577"
vim.g.terminal_color_10 = "#b2f7c1"
vim.g.terminal_color_11 = "#faec85"
vim.g.terminal_color_12 = "#b8d4f7"
vim.g.terminal_color_13 = c.plum
vim.g.terminal_color_14 = "#9ce6de"
vim.g.terminal_color_15 = c.fg
