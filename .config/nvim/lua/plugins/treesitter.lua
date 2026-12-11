return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	branch = "main",
	config = function()
		local parsers = {
			"bash",
			"css",
			"diff",
			"dockerfile",
			"git_config",
			"gitcommit",
			"gitignore",
			"graphql",
			"html",
			"hyprlang",
			"ini",
			"java",
			"javascript",
			"lua",
			"markdown",
			"markdown_inline",
			"nginx",
			"python",
			"query",
			"regex",
			"requirements",
			"rust",
			"scss",
			"sql",
			"ssh_config",
			"svelte",
			"toml",
			"tsx",
			"typescript",
			"vim",
			"vimdoc",
			"xml",
			"yaml",
		}

		require("nvim-treesitter").install(parsers)

		local group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true })
		vim.api.nvim_create_autocmd("FileType", {
			group = group,
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match)
				if not lang then
					return
				end

				if vim.treesitter.language.add(lang) then
					vim.treesitter.start(args.buf, lang)
				end
			end,
		})
	end,
}
