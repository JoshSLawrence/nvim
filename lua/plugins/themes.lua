return {
	-- Only tokyonight is applied at startup (see tokyonight below). The
	-- other colorschemes are lazy and load on demand, e.g. via the Snacks
	-- colorschemes picker (<leader>uC), which scans unloaded plugins too.
	{
		"catppuccin/nvim",
		name = "catppuccin",
		lazy = true,
		opts = {
			transparent_background = true,
		},
	},
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		-- Follows the terminal, not the OS, so a terminal pinned to dark on a
		-- light OS stays dark. Neovim sets 'background' from the terminal's
		-- background colour (OSC 11) before this runs, and updates it live
		-- when the terminal reports a light/dark switch (mode 2031). The
		-- plain "tokyonight" colorscheme picks style or light_style from
		-- 'background' and is reloaded whenever it changes.
		opts = {
			style = "night",
			light_style = "day",
			transparent = true,
		},
		config = function(_, opts)
			require("tokyonight").setup(opts)
			vim.cmd.colorscheme("tokyonight")
		end,
	},
	{
		"rose-pine/neovim",
		name = "rose-pine",
		lazy = true,
		opts = {},
	},
	{
		"webhooked/kanso.nvim",
		lazy = true,
		opts = {},
	},
	{
		"ayu-theme/ayu-vim",
		lazy = true,
	},
}
