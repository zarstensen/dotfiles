require("utils.lload")("BufEnter", function()
	vim.pack.add({
		"https://github.com/lewis6991/gitsigns.nvim",
	})

	require("gitsigns").setup()
end)

local gitsigns_leader = "<leader>g"

vim.keymap.set(
	{ "n", "v", "x" },
	gitsigns_leader .. "b",
	":Gitsigns blame_line<CR>",
	{ desc = "Git Blame Current Line" }
)
vim.keymap.set({ "n", "v", "x" }, gitsigns_leader .. "B", ":Gitsigns blame<CR>", { desc = "Open Git Blame Panel" })

vim.keymap.set(
	{ "n", "v", "x" },
	gitsigns_leader .. "hp",
	":Gitsigns preview_hunk_inline<CR>",
	{ desc = "Preview Hunk" }
)
vim.keymap.set({ "n", "v", "x" }, gitsigns_leader .. "hj", ":Gitsigns nav_hunk next<CR>", { desc = "Go To Next Hunk" })
vim.keymap.set({ "n", "v", "x" }, gitsigns_leader .. "hk", ":Gitsigns nav_hunk prev<CR>", { desc = "Go To Prev Hunk" })
vim.keymap.set({ "n", "v", "x" }, gitsigns_leader .. "hs", ":Gitsigns stage_hunk<CR>", { desc = "Stage Hunk" })
vim.keymap.set({ "n", "v", "x" }, gitsigns_leader .. "hx", ":Gitsigns reset_hunk<CR>", { desc = "Discard Hunk Changes" })

vim.keymap.set({ "n", "v", "x" }, gitsigns_leader .. "hu", ":Gitsigns undo_stage_hunk<CR>", { desc = "Unstage Hunk" })
