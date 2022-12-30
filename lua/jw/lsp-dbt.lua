-- Configure lsp for dbt development.
local lspconfig = require 'lspconfig'
local configs = require 'lspconfig.configs'
local util = require 'lspconfig.util'
local cmp_nvim_lsp = require 'cmp_nvim_lsp'

local root_files = {
  'dbt_project.yml',
}

-- This follows the docs here but does not work at all.
--
-- https://github.com/neovim/nvim-lspconfig/blob/master/doc/lspconfig.txt
--
-- See *lspconfig-new*.
--
-- if not configs.dbt then
--   configs.dbt = {
--     default_config = {
--       cmd = { "dbt", "lsp", },
--       filetypes = {'sql'},
--       root_dir = util.root_pattern(unpack(root_files)),
--       settings = {},
--     },
--   }
-- end

-- This does not work.  I get::
--
--   "Errror" referencing nil value.
--
-- lspconfig.dbt.setup {
-- }

-- Let's try a simple SQL language server:
--
--   https://github.com/joe-re/sql-language-server
--
-- This does not work.  I get this problem and nothing works::
--
--   https://github.com/joe-re/sql-language-server/issues/128
--
-- This LSP is running though because it shows me syntax errors.
--
-- Unfortunately it also does not appear to support CTEs which makes it fairly
-- useless since basically every DBT file starts with a CTE.
--
-- lspconfig.sqlls.setup {
--   cmd = { "sql-language-server", "up", "--method", "stdio" , "--debug" },
--   filetypes = {'sql'},
--   root_dir = util.root_pattern(unpack(root_files)),
--   settings = {},
-- }

-- Let's have a crack with
--
--   https://github.com/fivetran/dbt-language-server
--
-- No idea how to execute this one at all.
