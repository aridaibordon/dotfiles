return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-tree/nvim-web-devicons",
	},
	lazy = false,
	opts = {
		update_focused_file = {
			enable = true,
			update_root = true,
		},
		reload_on_bufenter = true,
		close_if_last_window = true,
		filesystem = {
			filtered_items = {
				visible = false,
				hide_dotfiles = false,
				hide_gitignored = true,
				hide_by_name = { ".git", ".DS_Store", ".venv" },
			},
		},
	},
	keys = {
		{ "<leader>ee", "<cmd>Neotree focus<cr>", desc = "Open file browser (neo-tree)" },
		{ "<leader>eq", "<cmd>Neotree close<cr>", desc = "Close file browser (neo-tree)" },
		{ "<leader>eb", "<cmd>Neotree toggle buffers right<cr>", desc = "Open list of buffers (neo-tree)" },
		{ "<leader>eg", "<cmd>Neotree toggle git_status right<cr>", desc = "Open git status tree (neo-tree)" },
	},
}
