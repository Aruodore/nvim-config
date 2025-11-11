return {
	-- LSP: gopls
	{
		"neovim/nvim-lspconfig",
		opts = {
			servers = {
				gopls = {
					settings = {
						gopls = {
							gofumpt = true,
							analyses = { unusedparams = true, shadow = true },
							staticcheck = true,
						},
					},
				},
			},
		},
	},

	-- Formatting & linting
	-- {
	-- 	"nvimtools/none-ls.nvim",
	-- 	opts = function(_, opts)
	-- 		local nls = require("null-ls")
	-- 		opts.sources = vim.list_extend(opts.sources or {}, {
	-- 			nls.builtins.formatting.gofmt,
	-- 			nls.builtins.formatting.goimports,
	-- 			nls.builtins.formatting.golines,
	-- 			nls.builtins.diagnostics.golangci_lint,
	-- 		})
	-- 	end,
	-- },
	--
	-- Core DAP
	{
		"mfussenegger/nvim-dap",
		config = function()
			local dap = require("dap")
			-- optional minimal config
			dap.defaults.fallback.terminal_win_cmd = "50vsplit new"
		end,
	},

	-- Debugging for Go
	{
		"leoluz/nvim-dap-go",
		ft = "go",
		dependencies = { "mfussenegger/nvim-dap" },
		config = function()
			require("dap-go").setup()
		end,
	},

	-- Testing for Go
	{
		"nvim-neotest/neotest",
		dependencies = { "nvim-neotest/neotest-go" },
		opts = function(_, opts)
			opts.adapters = opts.adapters or {}
			table.insert(
				opts.adapters,
				require("neotest-go")({
					experimental = { test_table = true },
				})
			)
		end,
	},
}
