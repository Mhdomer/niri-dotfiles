require "nvchad.options"

local o = vim.o
o.cursorlineopt = "both"
o.relativenumber = false
o.wrap = true
o.linebreak = true
o.scrolloff = 8
o.swapfile = false
o.backup = false

-- Neovim 0.12 + nvim-treesitter (main branch) needs explicit treesitter start per buffer
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
