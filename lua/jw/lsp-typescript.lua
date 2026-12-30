-- Configures typescript lsp.
--
-- Requirements:
--
--   npm i -g typescript typescript-language-server
--
-- We might consider using:
--
-- https://github.com/pmizio/typescript-tools.nvim
--
-- Which is a bit more bleeding edge.
local lsp = require('lspconfig')
local cmp_nvim_lsp = require('cmp_nvim_lsp')

-- Part of the recommended configuration.  I have no idea what this does.
local capabilities = cmp_nvim_lsp.default_capabilities(vim.lsp.protocol.make_client_capabilities())

-- Seems like this is old and replaced by tsc at some point but isn't there for
-- me.
lsp.ts_ls.setup({
  capabilities = capabilities,
  on_attach = function(client, bufnr)
    -- Enable completion triggered by <c-x><c-o>
    vim.api.nvim_buf_set_option(bufnr, 'omnifunc', 'v:lua.vim.lsp.omnifunc')

    -- Mappings.
    local opts = { noremap = true, silent = true }
    vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gD', '<Cmd>lua vim.lsp.buf.declaration()<CR>', opts)

  end
})
