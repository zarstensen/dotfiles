vim.pack.add({
	"https://github.com/mfussenegger/nvim-dap",

	-- installation manager for DAP, LSP, Linter and Formatter
	"https://github.com/mason-org/mason.nvim",
	-- make mason and nvim-dap work better together
	"https://github.com/jay-babu/mason-nvim-dap.nvim",

	-- persist breakpoints accross sessions
	"https://github.com/Weissle/persistent-breakpoints.nvim",
	-- overseer dap integration
	"https://github.com/stevearc/overseer.nvim.git",
})

require("mason").setup()

require("mason-nvim-dap").setup({
	ensure_installed = {
		"python",
		"codelldb",
		"javadbg",
		"delve",
	},
	automatic_installation = true,
})

require("persistent-breakpoints").setup({
	load_breakpoints_event = { "BufReadPost" },
})

vim.keymap.set("n", "<F5>", ":DapContinue<CR>", { desc = "Debug: Start / Continue" })

vim.keymap.set("n", "<F17>", function()
	local dap = require("dap")

	if dap.session() then
		dap.terminate()
	else
		dap.run_last()
	end
end, { desc = "Debug: Rerun / Terminate" })

vim.keymap.set("n", "<F11>", ":DapStepInto<CR>", { desc = "Debug: Step Into" })
vim.keymap.set("n", "<F10>", ":DapStepOver<CR>", { desc = "Debug: Step Over" })
vim.keymap.set("n", "<F12>", ":DapStepOut<CR>", { desc = "Debug: Step Out" })
-- vim.keymap.set("n", "<F7>", ":DapViewToggle<CR>", { desc = "Debug: Toggle Last Session Result" })

-- breakpoint maps
vim.keymap.set("n", "<leader>b", ":PBToggleBreakpoint<CR>", { desc = "Debug: Toggle [B]reakpoint" })
vim.keymap.set("n", "<leader>Bdd", ":PBClearAllBreakpoints<CR>", { desc = "Clear All Breakpoints" })
vim.keymap.set("n", "<leader>Bc", ":PBSetConditionalBreakpoint<CR>", { desc = "Set [C]onditional [B]reakpoint" })
vim.keymap.set("n", "<leader>Bl", ":PBSetLogPoint<CR>", { desc = "Set [L]ogpoint" })

-- Remember the last used configuration per filetype and show it first.
do
	local dap = require("dap")
	local async = require("dap.async")
	local notify = require("dap.utils").notify

	local state_file = vim.fn.stdpath("state") .. "/dap-last-config.json"
	local last_by_ft = {}

	local function load_state()
		local ok, lines = pcall(vim.fn.readfile, state_file)
		if not ok or #lines == 0 then
			return
		end
		local decoded_ok, decoded = pcall(vim.json.decode, table.concat(lines, "\n"))
		if decoded_ok and type(decoded) == "table" then
			last_by_ft = decoded
		end
	end

	local function save_state()
		pcall(vim.fn.writefile, { vim.json.encode(last_by_ft) }, state_file)
	end

	load_state()

	local function same_config(a, b)
		return a
			and b
			and a.name == b.name
			and a.type == b.type
			and a.request == b.request
	end

	dap.listeners.on_config["user.remember-last-config"] = function(config)
		if config and config.name then
			last_by_ft[vim.bo.filetype] = {
				name = config.name,
				type = config.type,
				request = config.request,
			}
			save_state()
		end
		return config
	end

	local function collect_configs(bufnr)
		local all = {}
		local providers = vim.tbl_keys(dap.providers.configs)
		table.sort(providers)
		for _, provider in ipairs(providers) do
			local configs = dap.providers.configs[provider](bufnr)
			if vim.islist(configs) then
				vim.list_extend(all, configs)
			end
		end
		return all
	end

	local function select_config_and_run(opts)
		local bufnr = vim.api.nvim_get_current_buf()
		local filetype = vim.bo[bufnr].filetype
		local configs = collect_configs(bufnr)

		opts = opts or {}
		opts.filetype = opts.filetype or filetype

		if #configs == 0 then
			notify(
				string.format(
					"No configuration found for `%s`. You need to add configs to `dap.configurations.%s` (See `:h dap-configuration`)",
					filetype,
					filetype
				),
				vim.log.levels.INFO
			)
			return
		end

		local last = last_by_ft[filetype]
		if last then
			for i, config in ipairs(configs) do
				if same_config(config, last) then
					table.remove(configs, i)
					table.insert(configs, 1, config)
					break
				end
			end
		end

		if #configs == 1 then
			dap.run(configs[1], opts)
			return
		end

		vim.ui.select(configs, {
			prompt = "Configuration: ",
			format_item = function(config)
				return config.name
			end,
		}, function(config)
			if config then
				dap.run(config, opts)
			else
				notify("No configuration selected", vim.log.levels.INFO)
			end
		end)
	end

	local continue = dap.continue
	dap.continue = function(opts)
		opts = opts or {}
		if next(dap.sessions()) ~= nil and not opts.new then
			return continue(opts)
		end
		return async.run(function()
			select_config_and_run(opts)
		end)
	end
end
