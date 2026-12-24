------------------------------- [VIM Globals] -------------------------------

-- IMPORTANT: mapleader/maplocalleader must be set before lazy.nvim loads
-- (see init.lua load order) so that plugin mappings pick up the right leader.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

------------------------------- [VIM Options] -------------------------------

-- Hide fill characters
vim.opt.fillchars = { eob = " " }

-- vertical split to right side so that current file stays in postion
vim.opt.splitright = true

-- ignore case when search with /
vim.opt.ignorecase = true

-- Allow for cross session undo history
vim.opt.undofile = true

-- Fat cursor in insert mode
vim.opt.guicursor = ""

-- Dark vertical guide line for line length limits
vim.opt.colorcolumn = "80"

vim.opt.wrap = false

-- Enable mouse mode
vim.opt.mouse = "a"

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true

vim.opt.expandtab = true
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Map both neovim registers to the system clipboard
vim.opt.clipboard = "unnamedplus"

------------------------------- [Windows shell] -------------------------------

-- Use PowerShell 7 instead of cmd.exe for :terminal, Snacks.terminal and :!.
-- The flags are from :help shell-pwsh; 'shell' can't be changed on its own
-- because the defaults are cmd.exe syntax. The help's
-- $__SuppressAnsiEscapeSequences workaround is left out because interactive
-- terminals would inherit it.
local is_windows = vim.fn.has("win32") == 1

-- The Microsoft Store build puts only an app execution alias on PATH, which
-- Neovim reports as "not executable". Add the folder the alias points to; it
-- is looked up on every start because its name changes with each update.
if is_windows and vim.fn.executable("pwsh") == 0 then
	local target = vim.uv.fs_readlink(vim.fs.normalize("$LOCALAPPDATA/Microsoft/WindowsApps/pwsh.exe"))
	if target then
		vim.env.PATH = vim.env.PATH .. ";" .. vim.fn.fnamemodify(target, ":h")
	end
end

if is_windows and vim.fn.executable("pwsh") == 1 then
	vim.opt.shelltemp = false
	vim.opt.shell = "pwsh"
	vim.opt.shellcmdflag = table.concat({
		"-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command ",
		"[Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();",
		"$PSDefaultParameterValues['Out-File:Encoding']='utf8';",
		"$PSStyle.OutputRendering = 'PlainText';",
	})
	vim.opt.shellpipe = "> %s 2>&1"
	vim.opt.shellquote = ""
	vim.opt.shellxquote = ""
end
