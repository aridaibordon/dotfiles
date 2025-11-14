-- Key mappings
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>q", "<CMD>quit<CR>", { desc = "Close current window" })
vim.keymap.set("n", "<leader>w", "<CMD>write<CR>", { desc = "Write current file" })
vim.keymap.set("n", "<leader>r", "<CMD>checktime<CR>", { desc = "Reload files" })

-- Better window and buffer navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

vim.keymap.set("n", "<leader>bd", "<CMD>bd<CR>", { desc = "Delete current buffer" })
vim.keymap.set("n", "<leader>bn", "<CMD>bn<CR>", { desc = "Open next buffer" })
vim.keymap.set("n", "<leader>bp", "<CMD>bp<CR>", { desc = "Open previous buffer" })

-- Splitting & Resizing
vim.keymap.set("n", "<leader>sh", "<CMD>new<CR>", { desc = "Create new horizontal window" })
vim.keymap.set("n", "<leader>sv", "<CMD>vne<CR>", { desc = "Create new vertical window" })
vim.keymap.set("n", "<C-Up>", "<CMD>resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", "<CDM>resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", "<CMD>vertical resize -2<CR>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", "<CMD>vertical resize +2<CR>", { desc = "Increase window width" })

-- Move lines up/down
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Search mappings
local function search_and_replace()
	local search = vim.fn.input("Search for: ")
	if search == "" then
		return
	end

	local replace = vim.fn.input("Replace with: ")
	vim.cmd("%s/" .. search .. "/" .. replace .. "/gcI")
end

vim.keymap.set("n", "<leader>sr", search_and_replace, { desc = "Search and replace" })
vim.keymap.set("n", "<ESC>", "<CMD>nohlsearch<CR>", { desc = "Deactivate search highlighting" })

-- Toggle text wrapping
local function toggle_wrapping()
	local enabled = not vim.opt.wrap:get()
	vim.opt.wrap = enabled
	print("Wrapping " .. (enabled and "ON" or "OFF"))
end

vim.keymap.set("n", "<leader>fw", toggle_wrapping, { desc = "Toggle text wrapping" })

-- Terminal mappings
local function manage_terminal()
	local last_terminal = nil

	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if vim.api.nvim_buf_is_loaded(buf) then
			local name = vim.api.nvim_buf_get_name(buf)
			if name:match("^term://") then
				last_terminal = buf
			end
		end
	end

	if last_terminal then
		local windows = vim.api.nvim_list_wins()
		for _, win in ipairs(windows) do
			if vim.api.nvim_win_get_buf(win) == last_terminal then
				vim.api.nvim_set_current_win(win)
				return
			end
		end
	else
		vim.cmd("belowright 20new")
		vim.cmd("terminal")
	end
end

vim.keymap.set("n", "<leader>t", manage_terminal, { desc = "Create/focus terminal window" })
vim.keymap.set("t", "<ESC>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
