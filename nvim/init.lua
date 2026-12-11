vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_nvim_dir_plugin = true -- 0.13 builtin directory browser
vim.g.mapleader = " "
vim.g.maplocalleader = ","

if vim.fn.argc() == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
	vim.cmd.cd(vim.fn.argv(0))
end

vim.cmd("packadd nvim.undotree")
vim.keymap.set("n", "<leader>u", require("undotree").open)

require("options")
require("keymaps")
require("autocmds")
require("plugins")

--Plugins with config
require("plugin.mini-icons")
require("plugin.neo-tree")
require("plugin.catppuccin")
require("plugin.mason")
require("plugin.conform")
require("plugin.lint")
require("plugin.auto-session")
require("plugin.statuscol")
require("plugin.indent_blankline")
require("plugin.fzf-lua")
require("plugin.lualine")
require("plugin.lsp-keymaps")
require("plugin.copilot")
require("plugin.dap")
require("plugin.neotest")
require("plugin.termite")
require("plugin.blink")
require("plugin.treesitter")
require("plugin.cmake")

require("render-markdown").setup({
	file_types = { "markdown" },
	render_modes = true,
	sign = { enabled = false },
})

require("filemention").setup({
	filetypes = { "markdown", "text", "gitcommit" },
})

vim.o.cmdheight = 1
require("vim._core.ui2").enable()

require("which-key").setup({
	delay = 800, -- ms before which-key popup shows
})
require("gitsigns").setup({
	current_line_blame = true,
})
require("nvim-autopairs").setup({ fast_wrap = {}, disable_filetype = { "vim" } })
require("treewalker").setup({
	scope_confined = true,
})
require("grug-far").setup({})
require("custom_plugins.comment_textobject")
require("custom_plugins.asm").setup()
require("custom_plugins.pack_ui").setup()
require("custom_plugins.buffer_history").setup({
	ignored_filetypes = {
		checkhealth = true,
		termite = true,
	},
})
require("inlinediff").setup({
	colors = {
		InlineDiffAddContext = "#2a3b29",
		InlineDiffAddChange = "#3d5a3a",
		InlineDiffDeleteContext = "#3d2529",
		InlineDiffDeleteChange = "#5a2d33",
	},
})
require("peeper_picker").setup({
	jump = "edit",
	ignored_dirs = { "install", "log" },
})
require("neogit").setup({})
require("fluoride").setup({
	max_depth = 3,
})
require("diffview").setup({
	default_args = {
		DiffviewOpen = { "--imply-local" },
	},
})

require("nvim-surround").setup({
	surrounds = {
		["c"] = {
			add = { "/*", "*/" },
			find = "/%*.-%*/",
			delete = "^(/%*)().-(%*/)()$",
		},
	},
})

vim.cmd.colorscheme("catppuccin")
vim.diagnostic.config({
	virtual_text = false,
	virtual_lines = false,
	underline = true,
	severity_sort = true,
	float = {
		border = "rounded",
		source = "if_many",
	},
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "",
			[vim.diagnostic.severity.WARN] = "",
			[vim.diagnostic.severity.INFO] = "",
			[vim.diagnostic.severity.HINT] = "",
		},
	},
})

vim.lsp.enable({ "clangd", "gopls", "bashls", "pyright", "lua_ls", "cmake", "asm-lsp" })
