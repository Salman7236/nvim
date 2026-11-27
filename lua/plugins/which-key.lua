-- Useful plugin to show you pending keybinds.
vim.pack.add({ "https://github.com/folke/which-key.nvim" })

---@diagnostic disable-next-line: missing-fields, param-type-mismatch
require("which-key").setup({
	-- Delay between pressing a key and opening which-key (milliseconds)
	delay = 0,
	icons = { mappings = vim.g.have_nerd_font },
	-- Document existing key chains
	spec = {
		{ "<leader>f", group = "[F]ind" },
		{ "<leader>s", group = "[S]plit" },
		{ "<leader>b", group = "[B]uffer" },
		{ "<leader>t", group = "[T]oggle" },
		{ "<leader>h", group = "Git [H]unk", mode = { "n", "v" } }, -- Enable gitsigns recommended keymaps first
		{ "gr", group = "LSP Actions", mode = { "n" } },
	},
})
