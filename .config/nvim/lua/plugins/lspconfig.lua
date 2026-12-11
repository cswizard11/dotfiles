return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"mason-org/mason.nvim",
		"mason-org/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	config = function()
		local servers = {
			"bashls",
			"cssls",
			"docker_compose_language_service",
			"dockerls",
			"eslint",
			"html",
			"hyprls",
			"jdtls",
			"jsonls",
			"lemminx",
			"lua_ls",
			"marksman",
			"rust_analyzer",
			"svelte",
			"tailwindcss",
			"ts_ls",
			"yamlls",
		}

		require("mason").setup()
		require("mason-lspconfig").setup({
			-- Automatically install the listed language servers
			ensure_installed = servers,
			-- Enable the listed servers, handling packages as they finish installing
			automatic_enable = servers,
		})

		-- Install formatters and linters (not LSP servers)
		require("mason-tool-installer").setup({
			ensure_installed = {
				"prettier",
			},
		})

		vim.diagnostic.config({
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = "",
					[vim.diagnostic.severity.WARN] = "",
					[vim.diagnostic.severity.INFO] = "",
					[vim.diagnostic.severity.HINT] = "󰌵",
				},
				linehl = {
					[vim.diagnostic.severity.ERROR] = "DiagnosticError",
					[vim.diagnostic.severity.WARN] = "DiagnosticWarn",
					[vim.diagnostic.severity.INFO] = "DiagnosticInfo",
					[vim.diagnostic.severity.HINT] = "DiagnosticHint",
				},
				numhl = {
					[vim.diagnostic.severity.ERROR] = "DiagnosticError",
					[vim.diagnostic.severity.WARN] = "DiagnosticWarn",
					[vim.diagnostic.severity.INFO] = "DiagnosticInfo",
					[vim.diagnostic.severity.HINT] = "DiagnosticHint",
				},
			},
		})
	end,
}
