require("user.keymappings")
require("user.autocmds")
require("user.filetypes")
require("user.vim")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		io.stderr:write("lazy.nvim clone failed (exit " .. vim.v.shell_error .. "):\n" .. out .. "\n")
		os.exit(1)
		end
		end
		vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	spec = {
		{ import = "plugins" },
		{ import = "lsp" },
	},
	change_detection = {
		enabled = false,
		notify = false,
	},
})
