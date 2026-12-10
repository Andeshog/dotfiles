local formatters_by_ft = {
	c = { "clang_format" },
	cpp = { "clang_format" },
	lua = { "stylua" },
	go = { "goimports", "gofmt" },
	sh = { "shfmt" },
	bash = { "shfmt" },
}

require("conform").setup({
	formatters_by_ft = formatters_by_ft,
	formatters = {
		clang_format = {
			command = "clang-format",
			stdin = true,
			args = function(_, ctx)
				local args = {}
				local local_cfg =
					vim.fs.find({ ".clang-format", "_clang-format" }, { path = ctx.filename, upward = true })[1]

				if local_cfg ~= nil then
					table.insert(args, "--style=file")
				else
					table.insert(args, "--style=google")
				end

				table.insert(args, "--assume-filename")
				table.insert(args, ctx.filename)

				return args
			end,
		},
	},
	format_on_save = function(bufnr)
		if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
			return
		end
		local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
		if #vim.api.nvim_buf_get_extmarks(bufnr, mc_ns, 0, -1, { limit = 1 }) > 0 then
			return
		end

		local ft = vim.bo[bufnr].filetype
		if formatters_by_ft[ft] then
			return { timeout_ms = 2000, lsp_fallback = ft == "go" }
		end
	end,
})

vim.api.nvim_create_user_command("FormatOnSaveToggle", function()
	vim.g.disable_autoformat = not vim.g.disable_autoformat
	vim.notify("Format on save: " .. (vim.g.disable_autoformat and "off" or "on"))
end, { desc = "Toggle format on save" })
