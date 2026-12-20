local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system {
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  }
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- icons
  "kyazdani42/nvim-web-devicons",

  -- colorschemes
  {
    "catppuccin/nvim",
    config = function()
      require "config/catppuccin"
    end,
  },
  {
    "EdenEast/nightfox.nvim",
    config = function()
      -- require "config/nightfox"
    end,
  },

  -- start screen
  {
    "goolord/alpha-nvim",
    config = function()
      require "config/alpha"
    end,
  },

  -- file navigation
  {
    "kyazdani42/nvim-tree.lua",
    config = function()
      require "config/nvim-tree"
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
    config = function()
      require "config/telescope"
    end,
  },
  {
    "fgheng/winbar.nvim",
    config = function()
      require("winbar").setup { enabled = true, show_symbols = true }
    end,
  },

  -- code navigation
  "folke/trouble.nvim",
  "folke/todo-comments.nvim",
  {
    "akinsho/bufferline.nvim",
    dependencies = { "catppuccin/nvim" },
    config = function()
      require "config/bufferline"
    end,
  },
  {
    "lukas-reineke/indent-blankline.nvim",
    init = function()
      require("ibl").setup { indent = { char = "│" }, scope = { show_start = false, show_end = false } }
    end,
  },
  {
    "norcalli/nvim-colorizer.lua",
    config = function()
      require("colorizer").setup()
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    config = function()
      require "config/lualine"
    end,
    priority = 100,
  },
  {
    "petertriho/nvim-scrollbar",
    config = function()
      require("scrollbar").setup { show_in_active_only = true }
    end,
  },
  {
    "karb94/neoscroll.nvim",
    config = function()
      require "config/neoscroll"
    end,
  },

  -- formatter
  {
    "mhartington/formatter.nvim",
    config = function()
      require "config/formatter"
    end,
  },

  -- LSP
  {
    "nvimdev/lspsaga.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    config = function()
      require "config/lspsaga"
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "config.lsp-config"
    end,
  },
  {
    "williamboman/mason.nvim",
    config = function()
      require "config/mason"
    end,
  },
  {
    "saghen/blink.cmp",
    version = "1.*",
    dependencies = { "rafamadriz/friendly-snippets" },
    build = "cargo build --release",
    opts_extend = { "sources.default" },
    opts = {
      keymap = { preset = "enter" },
      appearance = { nerd_font_variant = "mono" },
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
      fuzzy = { implementation = "prefer_rust_with_warning" },
      signature = { enabled = false },
      completion = {
        documentation = { auto_show = true },
        ghost_text = { enabled = true },
        menu = {
          draw = {
            columns = { { "kind_icon" }, { "label", "label_description" } },
          },
        },
      },
    },
  },

  -- completion
  {
    "ray-x/lsp_signature.nvim",
    config = function()
      require "config/lsp_signature"
    end,
  },

  -- snippets
  "L3MON4D3/LuaSnip",
  "rafamadriz/friendly-snippets",

  -- tree-sitter
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require "config/nvim-treesitter"
    end,
  },

  -- git
  "tpope/vim-fugitive",
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup()
    end,
  },

  -- utils
  "lewis6991/impatient.nvim",
  "nvim-lua/plenary.nvim",
  "nvim-lua/popup.nvim",
  "gelguy/wilder.nvim",
  "SmiteshP/nvim-navic",
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      require("nvim-autopair").setup {
        disable_filetype = { "ocaml", "rust" },
      }
    end,
  },
  {
    "windwp/nvim-ts-autotag",
    config = function()
      require("nvim-ts-autotag").setup()
    end,
  },
  {
    "akinsho/toggleterm.nvim",
    config = function()
      require "config/terminal"
    end,
  },
  {
    "terrortylor/nvim-comment",
    config = function()
      require("nvim_comment").setup { comment_empty = false }
    end,
  },
  {
    "folke/noice.nvim",
    dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" },
    event = "VeryLazy",
    opts = {
      lsp = {
        signature = { enabled = false },
      },
    },
  },
  {
    "rcarriga/nvim-notify",
    opts = {
      max_width = 60,
      max_height = 5,
      render = "wrapped-compact",
    },
  },
}, { ui = { border = "single" } })
