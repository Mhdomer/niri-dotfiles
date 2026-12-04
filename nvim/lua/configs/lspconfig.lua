require("nvchad.configs.lspconfig").defaults()

local servers = {
  "bashls",
  "dockerls",
  "html",
  "cssls",
  "jsonls",
  "pyright",
  "terraformls",
  "ts_ls",
  "yamlls",
}

vim.lsp.enable(servers)
