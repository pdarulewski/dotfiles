-- lint and diagnostics

local M = {
	"mfussenegger/nvim-lint",
	event = "VeryLazy",
}

M.config = function()
	local ok, lint = pcall(require, "lint")
	if not ok then
		return
	end

	lint.linters_by_ft = {
		ansible = { "ansible-lint" },
		-- env = { "shellcheck" },
		go = { "golangcilint" },
		json = { "jsonlint" },
		latex = { "ltex" },
		lua = { "luacheck" },
		-- markdown = { "markdownlint" },
		python = { "ruff" },
		rust = { "clippy" },
		sh = { "shellcheck" },
		swift = { "swiftlint" },
		sql = { "sqlfluff" },
		yaml = { "yamllint" },
		zig = { "zlint" },
		zsh = { "zsh" },
		["*"] = { "codespell" },
	}

	vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost" }, {
		callback = function()
			require("lint").try_lint()
		end,
	})

	lint.linters.markdownlint.args =
		{ "--config", os.getenv("XDG_CONFIG_HOME") .. "/markdownlint/markdownlint.json", "--" }

	lint.linters.sqlfluff.args = {
		"lint",
		"--format=json",
	}

	lint.linters.luacheck.args = {
		"--globals",
		"vim",
		"--",
	}
end
return M
