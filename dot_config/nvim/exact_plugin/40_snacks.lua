-- Snacks setup
require("snacks").setup({
	styles = {},
	terminal = { shell = "fish" },
	bigfile = { enabled = true },
	notifier = { enabled = true },
	quickfile = { enabled = true },
	statuscolumn = { enabled = true },
	dashboard = {
		enabled = true,
		preset = {
			keys = {
				{ icon = "", key = "U", desc = "Update plugins", action = ":lua vim.pack.update()" },
				{ icon = "", key = "P", desc = "Show installed plugins", action = ":lua vim.pack.update(nil, { offline = true })" },
				{ icon = "", key = "n", desc = "New File", action = ":ene | startinsert" },
				{ icon = "", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
				{ icon = "", key = "q", desc = "Quit", action = ":qa" },
			}
		},
		sections = {
			{ section = "header" },
			{ section = "keys",  gap = 1, padding = 1 },
		},
	},
	words = { enabled = true },
	gh = { enabled = true },
	input = {
		enabled = true,
		win = {
			relative = "win",
		}
	},
	picker = {
		enabled = true,
		matcher = {
			frecency = true,
		}
	},
	image = {
		enabled = true,
	}
})

vim.api.nvim_create_autocmd("User", {
	pattern = "MiniFilesActionRename",
	callback = function(event)
		Snacks.rename.on_rename_file(event.data.from, event.data.to)
	end,
})

-- Keymaps
local wk = require("which-key")

wk.add({
	-- Notifications / UI
	{ "<leader>un",  function() Snacks.notifier.hide() end,                                 desc = "Dismiss All Notifications" },
	{ "<leader>uh",  function() Snacks.notifier.show_history() end,                         desc = "Show notification history" },
	{ "<leader>ud",  function() Snacks.bufdelete() end,                                     desc = "Delete Buffer" },
	{ "<leader>uR",  function() Snacks.rename() end,                                        desc = "Rename File" },
	{ "<leader>uc",  function() Snacks.bufdelete.other() end,                               desc = "Close all other buffers" },

	-- Terminal
	{ "<c-/>",       function() Snacks.terminal() end,                                      desc = "Toggle Terminal" },
	{ "<c-_>",       function() Snacks.terminal() end,                                      desc = "which_key_ignore" },

	-- Git
	{ "<F12>",       function() Snacks.lazygit() end,                                       desc = "Lazygit" },
	{ "<leader>gsh", function() Snacks.picker.git_log() end,                                desc = "Git search log" },
	{ "<leader>gsf", function() Snacks.picker.git_log_file() end,                           desc = "Git search log file" },
	{ "<leader>gf",  function() Snacks.lazygit.log_file() end,                              desc = "Lazygit Current File History" },
	{ "<leader>gl",  function() Snacks.lazygit.log() end,                                   desc = "Lazygit Log (cwd)" },

	-- GitHub
	{ "<leader>ghi", function() Snacks.picker.gh_issue() end,                               desc = "GitHub Issues (open)" },
	{ "<leader>ghI", function() Snacks.picker.gh_issue({ state = "all" }) end,              desc = "GitHub Issues (all)" },
	{ "<leader>ghp", function() Snacks.picker.gh_pr() end,                                  desc = "GitHub Pull Requests (open)" },
	{ "<leader>ghP", function() Snacks.picker.gh_pr({ state = "all" }) end,                 desc = "GitHub Pull Requests (all)" },

	-- Find / Picker
	{ "<leader>ff",  function() Snacks.picker.files({ hidden = true }) end,                 desc = "Find File" },
	{ "<leader>fF",  function() Snacks.picker.files({ hidden = true, dirs = { "~" } }) end, desc = "Find File in home" },
	{ "<leader>fc",  function() Snacks.picker.command_history() end,                        desc = "Command history" },
	{ "<leader>fg",  function() Snacks.picker.grep() end,                                   desc = "Live Grep" },
	{ "<leader>fb",  function() Snacks.picker.buffers() end,                                desc = "Buffers" },
	{ "<leader>f?",  function() Snacks.picker.help() end,                                   desc = "Help Tags" },
	{ "<leader>fw",  function() Snacks.picker.lsp_workspace_symbols() end,                  desc = "LSP workspace symbols" },
	{ "<leader>ft",  function() Snacks.picker.treesitter() end,                             desc = "Treesitter symbols" },
	{ "<leader>fm",  function() Snacks.picker.marks() end,                                  desc = "Marks" },
	{ "<leader>fj",  function() Snacks.picker.jumps() end,                                  desc = "Jumplist" },
	{ "<leader>fq",  function() Snacks.picker.qflist() end,                                 desc = "Quickfix" },
	{ "<leader>fo",  function() Snacks.picker.recent() end,                                 desc = "Recent files" },
	{ "<leader>fl",  function() Snacks.picker.lines() end,                                  desc = "File lines" },
	{ "<leader>fp",  function() Snacks.picker.projects() end,                               desc = "Projects" },
	{ "<leader>fP",  function() Snacks.picker.pickers() end,                                desc = "Pickers" },
	{ "<leader>fd",  function() Snacks.picker.diagnostics() end,                            desc = "Diagnostics" },

	-- Visual mode
	{ "<leader>fs",  function() Snacks.picker.grep_word() end,                              desc = "Visual selection or word",    mode = { "n", "x" } },
})
