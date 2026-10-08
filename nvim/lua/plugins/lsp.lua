return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "WhoIsSethDaniel/mason-tool-installer.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      vim.lsp.config("*", { capabilities = capabilities })
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
            completion = { callSnippet = "Replace" },
            workspace = { checkThirdParty = false },
          },
        },
      })
      vim.lsp.config("gopls", {
        settings = {
          gopls = {
            gofumpt = true,
            staticcheck = true,
            analyses = { unusedparams = true, shadow = true, nilness = true },
            codelenses = { gc_details = false, generate = true, regenerate_cgo = true, test = true, tidy = true, upgrade_dependency = true, vendor = true },
          },
        },
      })
      vim.lsp.config("basedpyright", {
        settings = {
          basedpyright = {
            analysis = { typeCheckingMode = "standard", diagnosticMode = "workspace" },
          },
        },
      })
      vim.lsp.config("ruff", { init_options = { settings = { configurationPreference = "filesystem" } } })
      vim.lsp.config("clangd", {
        cmd = { "clangd", "--background-index", "--clang-tidy", "--completion-style=detailed", "--header-insertion=iwyu" },
      })
      vim.lsp.config("rust_analyzer", {
        settings = {
          ["rust-analyzer"] = {
            check = { command = "clippy" },
            cargo = { allFeatures = true },
          },
        },
      })

      require("mason").setup()
      require("mason-tool-installer").setup({
        ensure_installed = {
          "gofumpt", "goimports", "black", "isort", "prettier", "clang-format", "stylua",
        },
        run_on_start = true,
      })
      require("mason-lspconfig").setup({
        ensure_installed = { "gopls", "basedpyright", "ruff", "ts_ls", "rust_analyzer", "clangd", "lua_ls" },
        automatic_enable = { "gopls", "basedpyright", "ruff", "ts_ls", "rust_analyzer", "clangd", "lua_ls" },
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(event)
          local buffer = event.buf
          local map = function(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = buffer, desc = desc })
          end

          map("gd", vim.lsp.buf.definition, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("gr", vim.lsp.buf.references, "References")
          map("gi", vim.lsp.buf.implementation, "Go to implementation")
          map("K", vim.lsp.buf.hover, "Hover documentation")
          map("<leader>ds", vim.lsp.buf.document_symbol, "Document symbols")
          map("<leader>ws", vim.lsp.buf.workspace_symbol, "Workspace symbols")
        end,
      })
    end,
  },
}
