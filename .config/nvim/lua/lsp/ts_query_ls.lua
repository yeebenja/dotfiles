-- ts_query_ls replaces Neovim's built-in query linter.
-- Required at import time by plugins/lsp.lua so `query_lint_on` is disabled
-- before ftplugin/query.lua is sourced.

local M = {}

M.mason_package = 'ts_query_ls'

function M.setup()
  vim.g.query_lint_on = {}

  vim.lsp.config('tsqueryls', {
    cmd = { 'ts_query_ls' },
    filetypes = { 'query' },
    root_markers = { '.tsqueryrc.json', 'queries', '.git' },
    init_options = {
      parser_install_directories = {
        vim.fn.stdpath 'data' .. '/site/parser/',
      },
      parser_aliases = {
        ecma = 'javascript',
        jsx = 'javascript',
        php_only = 'php',
      },
      language_retrieval_patterns = {
        -- :InspectTree / :EditQuery scratch buffer is named "<lang>/query_editor.scm"
        '([^/]+)/query_editor\\.scm$',
      },
    },
  })

  -- vim.lsp.enable() skips nofile buffers, so explicitly attach ts_query_ls to
  -- the small query editor opened with `o` inside :InspectTree (or :EditQuery).
  vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('tsqueryls-query-editor', { clear = true }),
    pattern = 'query',
    desc = 'Attach ts_query_ls to the treesitter query editor',
    callback = function(event)
      local buf = event.buf
      -- Neovim sets filetype before it names the scratch buffer, so wait until
      -- :EditQuery has finished setting it up.
      vim.schedule(function()
        if not vim.api.nvim_buf_is_valid(buf) then
          return
        end
        local name = vim.api.nvim_buf_get_name(buf)
        -- The syntax tree view is also ft=query; only the scratch editor needs LSP.
        if vim.bo[buf].buftype ~= 'nofile' or not name:match 'query_editor%.scm$' then
          return
        end

        local config = vim.lsp.config.tsqueryls
        if not config then
          return
        end
        config = vim.deepcopy(config)
        config.root_dir = vim.fs.root(buf, { '.tsqueryrc.json', 'queries', '.git' }) or vim.fn.getcwd()
        vim.lsp.start(config, { bufnr = buf })

        -- The query editor installs its own linter autocmd on TextChanged. Remove
        -- it so we don't get duplicate diagnostics alongside ts_query_ls.
        for _, autocmd in
          ipairs(vim.api.nvim_get_autocmds {
            group = 'nvim.treesitter.dev_edit',
            buffer = buf,
          })
        do
          if autocmd.desc and autocmd.desc:match 'diagnostics' then
            vim.api.nvim_del_autocmd(autocmd.id)
          end
        end
        vim.diagnostic.reset(vim.api.nvim_create_namespace 'nvim.treesitter.query_linter', buf)
      end)
    end,
  })
end

function M.enable()
  vim.lsp.enable 'tsqueryls'
end

return M
