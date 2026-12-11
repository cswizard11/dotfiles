return {
	"stevearc/oil.nvim",
	opts = function()
		-- Parse git command output into a lookup table, stripping trailing slashes
		local function parse_output(proc)
			local result = proc:wait()
			local ret = {}
			if result.code == 0 then
				for line in vim.gsplit(result.stdout, "\n", { plain = true, trimempty = true }) do
					line = line:gsub("/$", "")
					ret[line] = true
				end
			end
			return ret
		end

		-- Per-directory cache of gitignored files
		local function new_git_status()
			return setmetatable({}, {
				__index = function(self, key)
					local ignore_proc = vim.system(
						{ "git", "ls-files", "--ignored", "--exclude-standard", "--others", "--directory" },
						{ cwd = key, text = true }
					)
					local ret = { ignored = parse_output(ignore_proc) }
					rawset(self, key, ret)
					return ret
				end,
			})
		end
		local git_status = new_git_status()

		-- Clear the ignored-files cache whenever Oil refreshes
		local refresh = require("oil.actions").refresh
		local orig_refresh = refresh.callback
		refresh.callback = function(...)
			git_status = new_git_status()
			orig_refresh(...)
		end

		return {
			keymaps = {
				["<BS>"] = { "actions.parent", mode = "n" },
				["<ESC>"] = { "actions.close", mode = "n" },
			},
			-- Show dotfiles unless they are gitignored; never show .git
			view_options = {
				show_hidden = false,
				is_always_hidden = function(name, _)
					return name == ".git"
				end,
				is_hidden_file = function(name, bufnr)
					local dir = require("oil").get_current_dir(bufnr)
					-- no local directory (e.g. SSH): keep hidden files visible
					if not dir then
						return false
					end

					return git_status[dir].ignored[name] or false
				end,
			},
		}
	end,
	-- Optional dependencies
	dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
	-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
	lazy = false,
	keys = {
		{
			"<leader>o",
			function()
				vim.cmd("Oil " .. vim.fn.expand("%:p:h"))
			end,
			desc = "Oil",
		},
	},
}
