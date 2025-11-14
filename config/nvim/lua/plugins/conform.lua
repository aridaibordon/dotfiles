return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")

		conform.setup({
			format_on_save = {
				timeout_ms = 500,
				lsp_format = "fallback",
			},
			formatters_by_ft = {
				lua = { "stylua" },
				markdown = { "markdownlint" },
				python = { "ruff" },
				sh = { "shfmt" },
			},
			-- Work around for ruff formatter
			formatters = { ruff = { command = "ruff", args = { "format" }, stdin = false } },
		})
	end,
}
