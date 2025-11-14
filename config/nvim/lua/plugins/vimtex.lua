return {
	"lervag/vimtex",
	lazy = false,
	tag = "v2.15",
	config = function()
		-- Disable default keyboard mappings
		vim.g.vimtex_mapping_enabled = 0

		-- View and compile configuration
		vim.g.vimtex_view_method = "zathura"
		vim.g.vimtex_compiler_method = "latexmk"
	end,
	keys = {
		{ "<leader>ll", "<cmd>VimtexCompile<cr>", desc = "Compile tex file (vimtext)" },
		{ "<leader>lc", "<cmd>VimtexClean<cr>", desc = "Clean auxiliary files (vimtext)" },
		{ "<leader>lv", "<cmd>VimtexView<cr>", desc = "Open PDF viewer (vimtext)" },
	},
}
