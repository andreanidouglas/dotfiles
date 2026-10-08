return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      ensure_installed = {
        "bash", "c", "cpp", "go", "gomod", "gosum", "gowork", "html", "javascript",
        "json", "lua", "luadoc", "markdown", "markdown_inline", "python", "query",
        "rust", "toml", "tsx", "typescript", "vim", "vimdoc", "yaml",
      },
      highlight = { enable = true },
      indent = { enable = true },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "gnn",
          node_incremental = "grn",
          scope_incremental = "grc",
          node_decremental = "grm",
        },
      },
    },
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      defaults = {
        layout_strategy = "horizontal",
        sorting_strategy = "ascending",
        layout_config = { prompt_position = "top", preview_width = 0.55 },
        winblend = 0,
        file_ignore_patterns = { ".git/", "node_modules/", "target/", "vendor/", ".venv/" },
      },
      extensions = { fzf = { fuzzy = true, override_generic_sorter = true, override_file_sorter = true } },
    },
    config = function(_, opts)
      local telescope = require("telescope")
      telescope.setup(opts)
      telescope.load_extension("fzf")
    end,
  },
  { "stevearc/oil.nvim", dependencies = { "nvim-tree/nvim-web-devicons" }, opts = { view_options = { show_hidden = true } } },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = { delay = 300, spec = { { "<leader>", group = "Leader" } } },
  },
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = { focus = true },
  },
  { "numToStr/Comment.nvim", keys = { "gc", "gb" }, opts = {} },
  { "kylechui/nvim-surround", event = "VeryLazy", opts = {} },
  { "folke/todo-comments.nvim", dependencies = { "nvim-lua/plenary.nvim" }, event = { "BufReadPost", "BufNewFile" }, opts = {} },
  { "stevearc/dressing.nvim", event = "VeryLazy", opts = {} },
}
