-- nvim-dap
--
-- Shows how to use the DAP plugin to debug your code.
--
-- Primarily focused on configuring the debugger for Go, but can
-- be extended to other languages as well. That's why it's called
-- kickstart.nvim and not kitchen-sink.nvim ;)

return {
  -- NOTE: Yes, you can install new plugins here!
  'mfussenegger/nvim-dap',
  -- NOTE: And you can specify dependencies as well
  dependencies = {
    -- Creates a beautiful debugger UI
    'rcarriga/nvim-dap-ui',

    -- Required dependency for nvim-dap-ui
    'nvim-neotest/nvim-nio',

    -- Installs the debug adapters for you
    'williamboman/mason.nvim',
    'jay-babu/mason-nvim-dap.nvim',

    -- Add your own debuggers here
    -- 'leoluz/nvim-dap-go',
  },
  keys = {}, -- keymaps moved to plugin-keybindings.lua
  config = function()
    local dap = require 'dap'
    local dapui = require 'dapui'

    -- NOTE: I added the adapter for Python
    -- NOTE TO SELF: I guess you only need to add the adapter
    -- Configure Python adapter
    dap.adapters.python = {
      type = 'executable',
      command = './venv/python',
      args = { '-m', 'debugpy.adapter' },
    }
    dap.configurations.python = {
      -- {
      --   -- The first three options are required by nvim-dap
      --   type = 'python', -- the type here established the link to the adapter definition: `dap.adapters.python`
      --   request = 'launch',
      --   name = 'EECS 486 - Assignment 1',
      --
      --   -- Options below are for debugpy, see https://github.com/microsoft/debugpy/wiki/Debug-configuration-settings for supported options
      --   args = { 'cranfieldDocs/', '100' }, -- Add your Python script arguments here
      --
      --   program = '${file}', -- This configuration will launch the current file if used.
      --   pythonPath = function()
      --     -- debugpy supports launching an application with a different interpreter then the one used to launch debugpy itself.
      --     -- The code below looks for a `venv` or `.venv` folder in the current directly and uses the python within.
      --     -- You could adapt this - to for example use the `VIRTUAL_ENV` environment variable.
      --     local cwd = vim.fn.getcwd()
      --     if vim.fn.executable(cwd .. '/venv/bin/python') == 1 then
      --       return cwd .. '/venv/bin/python'
      --     elseif vim.fn.executable(cwd .. '/.venv/bin/python') == 1 then
      --       return cwd .. '/.venv/bin/python'
      --     else
      --       return '/usr/bin/python'
      --     end
      --   end,
      -- },

      -- {
      --   -- The first three options are required by nvim-dap
      --   type = 'python', -- the type here established the link to the adapter definition: `dap.adapters.python`
      --   request = 'launch',
      --   name = 'EECS 486 - Assignment 1 (Second Part)',
      --
      --   -- Options below are for debugpy, see https://github.com/microsoft/debugpy/wiki/Debug-configuration-settings for supported options
      --   args = { 'languageIdentification.data/training/', 'languageIdentification.data/test' }, -- Add your Python script arguments here
      --
      --   program = '${file}', -- This configuration will launch the current file if used.
      --   pythonPath = function()
      --     -- debugpy supports launching an application with a different interpreter then the one used to launch debugpy itself.
      --     -- The code below looks for a `venv` or `.venv` folder in the current directly and uses the python within.
      --     -- You could adapt this - to for example use the `VIRTUAL_ENV` environment variable.
      --     local cwd = vim.fn.getcwd()
      --     if vim.fn.executable(cwd .. '/venv/bin/python') == 1 then
      --       return cwd .. '/venv/bin/python'
      --     elseif vim.fn.executable(cwd .. '/.venv/bin/python') == 1 then
      --       return cwd .. '/.venv/bin/python'
      --     else
      --       return '/usr/bin/python'
      --     end
      --   end,
      -- },
      -- {
      --   -- The first three options are required by nvim-dap
      --   type = 'python', -- the type here established the link to the adapter definition: `dap.adapters.python`
      --   request = 'launch',
      --   name = 'EECS 486 - Assignment 2 Small Test',
      --
      --   -- Options below are for debugpy, see https://github.com/microsoft/debugpy/wiki/Debug-configuration-settings for supported options
      --   args = { 'tf.idf', 'tf.idf', '1', 'example/', 'example.queries' }, -- Add your Python script arguments here
      --
      --   program = '${file}', -- This configuration will launch the current file if used.
      --   pythonPath = function()
      --     -- debugpy supports launching an application with a different interpreter then the one used to launch debugpy itself.
      --     -- The code below looks for a `venv` or `.venv` folder in the current directly and uses the python within.
      --     -- You could adapt this - to for example use the `VIRTUAL_ENV` environment variable.
      --     local cwd = vim.fn.getcwd()
      --     if vim.fn.executable(cwd .. '/venv/bin/python') == 1 then
      --       return cwd .. '/venv/bin/python'
      --     elseif vim.fn.executable(cwd .. '/.venv/bin/python') == 1 then
      --       return cwd .. '/.venv/bin/python'
      --     else
      --       return '/usr/bin/python'
      --     end
      --   end,
      -- },
      -- {
      --   -- The first three options are required by nvim-dap
      --   type = 'python', -- the type here established the link to the adapter definition: `dap.adapters.python`
      --   request = 'launch',
      --   name = 'EECS 486 - Assignment 2',
      --
      --   -- Options below are for debugpy, see https://github.com/microsoft/debugpy/wiki/Debug-configuration-settings for supported options
      --   args = { 'tf.idf', 'tf.idf', '1', 'cranfieldDocs/', 'cranfield.queries' }, -- Add your Python script arguments here
      --
      --   program = '${file}', -- This configuration will launch the current file if used.
      --   pythonPath = function()
      --     -- debugpy supports launching an application with a different interpreter then the one used to launch debugpy itself.
      --     -- The code below looks for a `venv` or `.venv` folder in the current directly and uses the python within.
      --     -- You could adapt this - to for example use the `VIRTUAL_ENV` environment variable.
      --     local cwd = vim.fn.getcwd()
      --     if vim.fn.executable(cwd .. '/venv/bin/python') == 1 then
      --       return cwd .. '/venv/bin/python'
      --     elseif vim.fn.executable(cwd .. '/.venv/bin/python') == 1 then
      --       return cwd .. '/.venv/bin/python'
      --     else
      --       return '/usr/bin/python'
      --     end
      --   end,
      -- },
      -- {
      --   -- The first three options are required by nvim-dap
      --   type = 'python', -- the type here established the link to the adapter definition: `dap.adapters.python`
      --   request = 'launch',
      --   name = 'EECS 486 - Assignment 3 (crawler)',
      --
      --   -- Options below are for debugpy, see https://github.com/microsoft/debugpy/wiki/Debug-configuration-settings for supported options
      --   args = { 'myseedURLs.txt', '2500' }, -- Add your Python script arguments here
      --
      --   program = '${file}', -- This configuration will launch the current file if used.
      --   pythonPath = function()
      --     -- debugpy supports launching an application with a different interpreter then the one used to launch debugpy itself.
      --     -- The code below looks for a `venv` or `.venv` folder in the current directly and uses the python within.
      --     -- You could adapt this - to for example use the `VIRTUAL_ENV` environment variable.
      --     local cwd = vim.fn.getcwd()
      --     if vim.fn.executable(cwd .. '/venv/bin/python') == 1 then
      --       return cwd .. '/venv/bin/python'
      --     elseif vim.fn.executable(cwd .. '/.venv/bin/python') == 1 then
      --       return cwd .. '/.venv/bin/python'
      --     else
      --       return '/usr/bin/python'
      --     end
      --   end,
      -- },
      -- {
      --   -- The first three options are required by nvim-dap
      --   type = 'python', -- the type here established the link to the adapter definition: `dap.adapters.python`
      --   request = 'launch',
      --   name = 'EECS 486 - Assignment 3 (pagerank)',
      --
      --   -- Options below are for debugpy, see https://github.com/microsoft/debugpy/wiki/Debug-configuration-settings for supported options
      --   args = { 'crawler.output', 'links.output', '0.001' }, -- Add your Python script arguments here
      --
      --   program = '${file}', -- This configuration will launch the current file if used.
      --   pythonPath = function()
      --     -- debugpy supports launching an application with a different interpreter then the one used to launch debugpy itself.
      --     -- The code below looks for a `venv` or `.venv` folder in the current directly and uses the python within.
      --     -- You could adapt this - to for example use the `VIRTUAL_ENV` environment variable.
      --     local cwd = vim.fn.getcwd()
      --     if vim.fn.executable(cwd .. '/venv/bin/python') == 1 then
      --       return cwd .. '/venv/bin/python'
      --     elseif vim.fn.executable(cwd .. '/.venv/bin/python') == 1 then
      --       return cwd .. '/.venv/bin/python'
      --     else
      --       return '/usr/bin/python'
      --     end
      --   end,
      -- },
      {
        type = 'python',
        request = 'launch',
        name = 'most_active_cookie: cookie_log.csv -d 2018-12-09',

        args = { 'cookie_log.csv', '-d', '2018-12-09' },

        program = '${workspaceFolder}/most_active_cookie.py',
        pythonPath = function()
          local cwd = vim.fn.getcwd()
          if vim.fn.executable(cwd .. '/venv/bin/python') == 1 then
            return cwd .. '/venv/bin/python'
          elseif vim.fn.executable(cwd .. '/.venv/bin/python') == 1 then
            return cwd .. '/.venv/bin/python'
          else
            return '/usr/bin/python'
          end
        end,
      },
      {
        -- The first three options are required by nvim-dap
        type = 'python', -- the type here established the link to the adapter definition: `dap.adapters.python`
        request = 'launch',
        name = 'Generic Launch 1: No Arguments',

        -- Options below are for debugpy, see https://github.com/microsoft/debugpy/wiki/Debug-configuration-settings for supported options
        args = {}, -- Add your Python script arguments here

        program = '${file}', -- This configuration will launch the current file if used.
        pythonPath = function()
          -- debugpy supports launching an application with a different interpreter then the one used to launch debugpy itself.
          -- The code below looks for a `venv` or `.venv` folder in the current directly and uses the python within.
          -- You could adapt this - to for example use the `VIRTUAL_ENV` environment variable.
          local cwd = vim.fn.getcwd()
          if vim.fn.executable(cwd .. '/venv/bin/python') == 1 then -- NOTE: nvim-dap will look for a venv and use that python interpreter
            return cwd .. '/venv/bin/python'
          elseif vim.fn.executable(cwd .. '/.venv/bin/python') == 1 then
            return cwd .. '/.venv/bin/python'
          else
            return '/usr/bin/python'
          end
        end,
      },
    }

    dap.configurations.java = {
      {
        type = 'java',
        request = 'attach',
        name = 'Attach to JVM (localhost:5005)',
        hostName = 'localhost',
        port = 5005,
      },
    }

    dap.adapters['pwa-node'] = {
      type = 'server',
      host = 'localhost',
      port = '${port}',
      executable = {
        command = 'node',
        args = { vim.fn.stdpath 'data' .. '/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js', '${port}' },
      },
    }

    dap.configurations.typescript = {
      {
        type = 'pwa-node',
        request = 'launch',
        name = 'Debug with tsx',
        runtimeExecutable = 'npx',
        runtimeArgs = { 'tsx' },
        program = '${file}',
        cwd = '${workspaceFolder}',
        sourceMaps = true,
        skipFiles = { '<node_internals>/**', 'node_modules/**' },
      },
    }

    dap.adapters.cpp = {
      type = 'executable',
      -- absolute path is important here, otherwise the argument in the `runInTerminal` request will default to $CWD/lldb-vscode
      command = '/usr/bin/lldb-vscode',
      name = 'lldb',
    }
    require('mason-nvim-dap').setup {
      -- Makes a best effort to setup the various debuggers with
      -- reasonable debug configurations
      automatic_installation = true,

      -- You can provide additional configuration to the handlers,
      -- see mason-nvim-dap README for more information
      handlers = {},

      ensure_installed = {},
    }

    local Canvas = getmetatable(require('dapui.render.canvas').new())
    local set_prompt = Canvas.set_prompt
    function Canvas:set_prompt(text, callback, opts)
      if opts and type(opts.fill) == 'string' then
        opts = vim.tbl_extend('force', opts, { fill = opts.fill:gsub('%s*\r?\n%s*', ' ') })
      end
      return set_prompt(self, text, callback, opts)
    end

    -- Dap UI setup
    -- For more information, see |:help nvim-dap-ui|
    dapui.setup {
      -- Set icons to characters that are more likely to work in every terminal.
      --    Feel free to remove or use ones that you like more! :)
      --    Don't feel like these are good choices.
      icons = { expanded = '▾', collapsed = '▸', current_frame = '*' },
      controls = {
        icons = {
          pause = '⏸',
          play = '▶ (F5)',
          step_into = '⏎ into(F1)',
          step_over = '⏭ over(F2)',
          step_out = '⏮ out(F3)',
          step_back = 'back',
          run_last = '▶▶',
          terminate = '⏹',
          disconnect = '⏏',
        },
      },
    }

    -- Change breakpoint icons
    vim.api.nvim_set_hl(0, 'DapBreak', { fg = '#e51400' })
    vim.api.nvim_set_hl(0, 'DapStop', { fg = '#ffcc00' })
    local breakpoint_icons = vim.g.have_nerd_font
        and { Breakpoint = '', BreakpointCondition = '', BreakpointRejected = '', LogPoint = '', Stopped = '' }
      or { Breakpoint = '●', BreakpointCondition = '⊜', BreakpointRejected = '⊘', LogPoint = '◆', Stopped = '⭔' }
    for type, icon in pairs(breakpoint_icons) do
      local tp = 'Dap' .. type
      local hl = (type == 'Stopped') and 'DapStop' or 'DapBreak'
      vim.fn.sign_define(tp, { text = icon, texthl = hl, numhl = hl })
    end

    dap.listeners.after.event_initialized['dapui_config'] = dapui.open
    dap.listeners.before.event_terminated['dapui_config'] = dapui.close
    dap.listeners.before.event_exited['dapui_config'] = dapui.close

    -- Install golang specific config
    -- require('dap-go').setup {
    --   delve = {
    --     -- On Windows delve must be run attached or it crashes.
    --     -- See https://github.com/leoluz/nvim-dap-go/blob/main/README.md#configuring
    --     detached = vim.fn.has 'win32' == 0,
    --   },
    -- }
  end,
}
