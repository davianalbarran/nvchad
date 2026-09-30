require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

map("n", "<C-t>", function()
  require("nvchad.themes").open { border = true }
end, {})

map("n", "<leader>rn", vim.lsp.buf.rename, {
  desc = "Rename symbol"
})

map("n", "<leader>ng", "<cmd>Neogit<cr>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
