return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local lint = require("lint")

		lint.linters_by_ft = {
			lua = { "luacheck" },
			python = { "ruff" },
			markdown = { "markdownlint" },
		}
		lint.linters.luacheck = {
			cmd = "luacheck",
			stdin = true,
			args = {
				"--globals",
				"vim",
				"lvim",
				"reload",
				"--",
			},
			stream = "stdout",
			ignore_exitcode = true,
			parser = require("lint.parser").from_errorformat("%f:%l:%c: %m", {
				source = "luacheck",
			}),
		}

		local group = vim.api.nvim_create_augroup("Linting", { clear = true })
		vim.api.nvim_create_autocmd({ "BufWritePost" }, {
			group = group,
			callback = function()
				lint.try_lint()
			end,
		})
	end,

	-- Configure warning/error messages
	opts = function()
		vim.diagnostic.config({
			virtual_text = {
				prefix = "●",
				spacing = 2,
				source = "if_many",
			},
			signs = false,
			underline = true,
			update_in_insert = false,
			severity_sort = true,
		})
	end,
}
