-- Servers are enabled only if their executable is on PATH.
-- Install them yourself (npm, pip, cargo, brew, scoop...). Add more here.
local servers = {
  lua_ls = "lua-language-server",
  pyright = "pyright-langserver",
  ruff = "ruff",
  ts_ls = "typescript-language-server",
  gopls = "gopls",
  clangd = "clangd",
  bashls = "bash-language-server",
  rust_analyzer = "rust-analyzer",
}

vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

for name, exe in pairs(servers) do
  if vim.fn.executable(exe) == 1 then
    vim.lsp.enable(name)
  end
end

vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  float = { border = "rounded" },
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local function m(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
    end
    m("gd", vim.lsp.buf.definition, "Go to definition")
    m("gr", vim.lsp.buf.references, "References")
    m("K", vim.lsp.buf.hover, "Hover")
    m("<leader>rn", vim.lsp.buf.rename, "Rename")
    m("<leader>ca", vim.lsp.buf.code_action, "Code action")
    m("<leader>f", function() vim.lsp.buf.format({ async = true }) end, "Format")
  end,
})
