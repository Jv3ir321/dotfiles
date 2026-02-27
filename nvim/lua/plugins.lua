require("lazy").setup({

-- =====================
-- KANAGAWA
-- =====================

{
    "rebelot/kanagawa.nvim",

    priority = 1000,

    config = function()

        vim.opt.termguicolors = true

        require("kanagawa").setup({
            transparent = true,
        })

        vim.cmd("colorscheme kanagawa")

    end
},

-- =====================
-- STATUS BAR
-- =====================

{
    "nvim-lualine/lualine.nvim",

    config = function()

        vim.opt.laststatus = 3
        vim.opt.showmode = false

        require("lualine").setup({

            options = {

                theme = "kanagawa",
                globalstatus = true,

                section_separators = "",
                component_separators = ""

            }

        })

    end
},

-- =====================
-- LSP
-- =====================

{
    "neovim/nvim-lspconfig",

    config = function()

        vim.lsp.config("clangd", {})
        vim.lsp.enable("clangd")

        vim.lsp.config("pyright", {})
        vim.lsp.enable("pyright")

        vim.lsp.config("lua_ls", {})
        vim.lsp.enable("lua_ls")

        vim.lsp.config("rust_analyzer", {})
        vim.lsp.enable("rust_analyzer")

    end
},

-- =====================
-- AUTOCOMPLETE
-- =====================

{
    "hrsh7th/nvim-cmp",

    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
    },

    config = function()

        local cmp = require("cmp")

        cmp.setup({

            mapping = cmp.mapping.preset.insert({

                ["<Tab>"] = cmp.mapping.select_next_item(),
                ["<CR>"] = cmp.mapping.confirm({ select = true }),

            }),

            sources = {
                { name = "nvim_lsp" }
            }

        })

    end
},

-- =====================
-- TREESITTER (FIX)
-- =====================

{
    "nvim-treesitter/nvim-treesitter",

    build = ":TSUpdate",

    lazy = false,

    config = function()

        local ok, configs = pcall(require, "nvim-treesitter.configs")

        if not ok then
            return
        end

        configs.setup({

            ensure_installed = {
                "c",
                "cpp",
                "lua",
                "python",
                "rust"
            },

            highlight = {
                enable = true
            }

        })

    end
},

-- =====================
-- TELESCOPE
-- =====================

{
    "nvim-telescope/telescope.nvim",

    dependencies = {
        "nvim-lua/plenary.nvim"
    }

}

})
