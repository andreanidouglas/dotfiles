return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "jay-babu/mason-nvim-dap.nvim",
      "leoluz/nvim-dap-go",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      require("mason-nvim-dap").setup({
        ensure_installed = { "codelldb", "debugpy", "delve", "js" },
        automatic_installation = true,
      })

      dapui.setup()
      require("dap-go").setup({})

      dap.adapters.codelldb = {
        type = "server",
        port = "${port}",
        executable = { command = "codelldb", args = { "--port", "${port}" } },
      }
      dap.adapters.python = {
        type = "executable",
        command = "debugpy-adapter",
      }
      dap.adapters["pwa-node"] = {
        type = "server",
        host = "127.0.0.1",
        port = "${port}",
        executable = { command = "js-debug-adapter", args = { "${port}" } },
      }

      local native_program = function(default_dir)
        return function()
          return vim.fn.input("Path to executable: ", default_dir(), "file")
        end
      end

      local native_config = {
        name = "Launch executable",
        type = "codelldb",
        request = "launch",
        program = native_program(function()
          return vim.fn.getcwd() .. "/"
        end),
        cwd = "${workspaceFolder}",
        stopOnEntry = false,
      }

      dap.configurations.c = { native_config }
      dap.configurations.cpp = vim.deepcopy(dap.configurations.c)
      dap.configurations.rust = vim.deepcopy(dap.configurations.c)

      dap.configurations.python = {
        {
          type = "python",
          request = "launch",
          name = "Launch current file",
          program = "${file}",
          pythonPath = function()
            return vim.fn.exepath("python3") ~= "" and vim.fn.exepath("python3") or vim.fn.exepath("python")
          end,
          console = "integratedTerminal",
        },
      }

      local js_config = {
        type = "pwa-node",
        request = "launch",
        name = "Launch current file",
        program = "${file}",
        cwd = "${workspaceFolder}",
        runtimeExecutable = "node",
        sourceMaps = true,
        skipFiles = { "<node_internals>/**" },
      }
      for _, filetype in ipairs({ "javascript", "javascriptreact", "typescript", "typescriptreact" }) do
        dap.configurations[filetype] = { vim.deepcopy(js_config) }
      end

      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end
    end,
  },
}
