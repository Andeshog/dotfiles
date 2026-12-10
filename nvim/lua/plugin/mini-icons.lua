-- C++ headers otherwise fall back to the cpp filetype icon (same as .cpp); use the .h icon
local header = { glyph = "󰫵", hl = "MiniIconsPurple" }

require("mini.icons").setup({
	extension = {
		hpp = header,
		hh = header,
		hxx = header,
	},
})

-- Must run before any plugin requires nvim-web-devicons
MiniIcons.mock_nvim_web_devicons()
