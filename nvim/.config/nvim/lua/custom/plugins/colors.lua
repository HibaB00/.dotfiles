local p = require("custom.palette")

-- Minimal/mono look on top of tokyonight (kept for its plugin integrations): text is grey,
-- keywords are bold, and only types (pink), numbers (yellow), strings (green) and functions (blue) get a color.
return {
	"folke/tokyonight.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		require("tokyonight").setup({
			style = "night",
			transparent = true, -- let kitty's background_opacity / blur show through
			on_colors = function(colors)
				colors.bg = p.bg
				colors.bg_dark = p.bg_dark
				colors.bg_float = p.bg_float
				colors.bg_popup = p.bg_float
				colors.bg_sidebar = p.bg
				colors.bg_statusline = p.bg_float
				colors.bg_highlight = p.bg_highlight
				colors.fg = p.fg
				colors.fg_dark = p.fg_dark
				colors.fg_gutter = p.gutter
				colors.comment = p.comment
				colors.dark3 = p.gutter
				colors.dark5 = p.comment
				colors.terminal_black = p.bg_select

				-- tokyonight's syntax slots, collapsed to greys plus the accents
				colors.blue = p.blue -- functions, titles, directories
				colors.blue1 = p.fg -- specials, delimiters
				colors.blue2 = p.blue
				colors.blue5 = p.fg -- operators, punctuation
				colors.blue6 = p.string
				colors.blue7 = p.comment
				colors.cyan = p.fg_bright -- keywords, preprocessor
				colors.purple = p.fg_bright
				colors.magenta = p.fg -- identifiers, constructors
				colors.magenta2 = p.magenta
				colors.teal = p.teal
				colors.green = p.string
				colors.green1 = p.fg -- properties, fields
				colors.green2 = p.green
				colors.yellow = p.fg -- parameters
				colors.orange = p.number -- numbers, booleans, constants
				colors.red = p.red
				colors.red1 = p.red

				-- tokyonight derives everything below before on_colors runs, so set it directly
				colors.error = p.red
				colors.warning = p.yellow
				colors.info = p.blue
				colors.hint = p.teal
				colors.todo = p.blue
				colors.black = p.bg_dark
				colors.border = p.bg_highlight
				colors.border_highlight = p.gutter
				colors.bg_visual = p.bg_select
				colors.bg_search = p.bg_select
				colors.fg_sidebar = p.fg_dark
				colors.fg_float = p.fg
				colors.git.add = p.green
				colors.git.change = p.blue
				colors.git.delete = p.red
				local blend = require("tokyonight.util").blend
				colors.diff = {
					add = p.diff_add,
					delete = p.diff_delete,
					change = blend(p.blue, 0.1, p.bg),
					text = blend(p.blue, 0.25, p.bg),
				}
				colors.rainbow = { p.fg_bright, p.magenta, p.number, p.string, p.blue, p.purple, p.orange, p.red } -- markdown headings

				-- :terminal (lazygit, snacks terminal) gets the same ANSI colors as kitty
				for _, name in ipairs({ "red", "green", "yellow", "blue", "magenta", "cyan" }) do
					colors.terminal[name], colors.terminal[name .. "_bright"] = p[name], p[name]
				end
				colors.terminal.black, colors.terminal.black_bright = p.bg, p.comment
				colors.terminal.white, colors.terminal.white_bright = p.fg, p.fg_bright
			end,
			on_highlights = function(hl)
				local function set(groups, spec)
					for _, group in ipairs(groups) do
						hl[group] = spec
					end
				end
				set({
					"Keyword",
					"Statement",
					"Include",
					"StorageClass",
					"@keyword",
					"@keyword.function",
					"@type.builtin", -- string, error, number
				}, { fg = p.fg_bright, bold = true })
				set({
					"Type",
					"@tag",
					"@tag.tsx",
					"@tag.javascript",
					"@lsp.type.interface",
					"@lsp.typemod.type.defaultLibrary",
					"@lsp.typemod.typeAlias.defaultLibrary",
					"@lsp.typemod.class.defaultLibrary",
					"@lsp.typemod.struct.defaultLibrary",
					"@lsp.typemod.enum.defaultLibrary",
				}, { fg = p.magenta })
				set({ "@module", "@punctuation.bracket", "Constant" }, { fg = p.fg })
				set({ "Number", "Boolean" }, { fg = p.number })
				-- rainbow-delimiters also paints JSX tag names, so mute it: brackets stay grey and tags pink.
				-- `sp` is invisible here but keeps the group defined; an empty one falls back to the plugin's rainbow.
				for _, name in ipairs({ "Red", "Yellow", "Blue", "Orange", "Green", "Violet", "Cyan" }) do
					hl["RainbowDelimiter" .. name] = { sp = p.fg }
				end
				set({ "@variable.builtin", "@module.builtin" }, { fg = p.fg_bright }) -- this, self
				set({ "LspReferenceText", "LspReferenceRead", "LspReferenceWrite" }, { bg = p.bg_highlight })

				hl.LineNr = { fg = p.gutter }
				hl.CursorLineNr = { fg = p.fg_dark, bg = p.bg_highlight }
				hl.CursorLine = { bg = p.bg_highlight }
				hl.NormalFloat = { bg = p.bg_float }
				hl.FloatBorder = { bg = p.bg_float, fg = p.gutter }
				hl.Pmenu = { bg = p.bg_float }
				hl.PmenuSel = { bg = p.bg_select }
				hl.DiagnosticUnnecessary = { fg = p.comment }
				hl.SnacksPickerListCursorLine = { fg = p.bg, bg = p.fg_dark } -- inverted row under the cursor
			end,
		})
		vim.cmd("colorscheme tokyonight-night")
	end,
}
