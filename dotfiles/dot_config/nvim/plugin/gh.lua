vim.pack.add({
	"https://github.com/ldelossa/litee.nvim",
	"https://github.com/ldelossa/gh.nvim",
})

require("litee.lib").setup()
require("litee.gh").setup()

local wk = require("which-key")
wk.add({
	{ "<leader>g", group = "Git" },
	{ "<leader>gH", group = "Github" },
	{ "<leader>gHc", group = "Commits" },
	{ "<leader>gHcc", "<cmd>GHCloseCommit<cr>", desc = "Close" },
	{ "<leader>gHce", "<cmd>GHExpandCommit<cr>", desc = "Expand" },
	{ "<leader>gHco", "<cmd>GHOpenToCommit<cr>", desc = "Open To" },
	{ "<leader>gHcp", "<cmd>GHPopOutCommit<cr>", desc = "Pop Out" },
	{ "<leader>gHcz", "<cmd>GHCollapseCommit<cr>", desc = "Collapse" },
	{ "<leader>gHi", group = "Issues" },
	{ "<leader>gHip", "<cmd>GHPreviewIssue<cr>", desc = "Preview" },
	{ "<leader>gHl", group = "Litee" },
	{ "<leader>gHlt", "<cmd>LTPanel<cr>", desc = "Toggle Panel" },
	{ "<leader>gHp", group = "Pull Request" },
	{ "<leader>gHpc", "<cmd>GHClosePR<cr>", desc = "Close" },
	{ "<leader>gHpd", "<cmd>GHPRDetails<cr>", desc = "Details" },
	{ "<leader>gHpe", "<cmd>GHExpandPR<cr>", desc = "Expand" },
	{ "<leader>gHpo", "<cmd>GHOpenPR<cr>", desc = "Open" },
	{ "<leader>gHpp", "<cmd>GHPopOutPR<cr>", desc = "PopOut" },
	{ "<leader>gHpr", "<cmd>GHRefreshPR<cr>", desc = "Refresh" },
	{ "<leader>gHpt", "<cmd>GHOpenToPR<cr>", desc = "Open To" },
	{ "<leader>gHpz", "<cmd>GHCollapsePR<cr>", desc = "Collapse" },
	{ "<leader>gHr", group = "Review" },
	{ "<leader>gHrb", "<cmd>GHStartReview<cr>", desc = "Begin" },
	{ "<leader>gHrc", "<cmd>GHCloseReview<cr>", desc = "Close" },
	{ "<leader>gHrd", "<cmd>GHDeleteReview<cr>", desc = "Delete" },
	{ "<leader>gHre", "<cmd>GHExpandReview<cr>", desc = "Expand" },
	{ "<leader>gHrs", "<cmd>GHSubmitReview<cr>", desc = "Submit" },
	{ "<leader>gHrz", "<cmd>GHCollapseReview<cr>", desc = "Collapse" },
	{ "<leader>gHt", group = "Threads" },
	{ "<leader>gHtc", "<cmd>GHCreateThread<cr>", desc = "Create" },
	{ "<leader>gHtn", "<cmd>GHNextThread<cr>", desc = "Next" },
	{ "<leader>gHtt", "<cmd>GHToggleThread<cr>", desc = "Toggle" },
})
