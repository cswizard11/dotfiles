return {
	"ms-jpq/coq_nvim",
	dependencies = {
		"ms-jpq/coq.artifacts",
		"ms-jpq/coq.thirdparty",
	},
	init = function()
		vim.o.autocompletetimeout = 1000
		vim.g.coq_settings = {
			["clients.lsp.weight_adjust"] = 1.5,
			["clients.lsp.resolve_timeout"] = 0.75,
		}
	end,
}
