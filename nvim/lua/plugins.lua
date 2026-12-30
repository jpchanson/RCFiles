-- lazy.nvim is installed by the built in plugin manager, and pinned in the spec
-- below so that only vim.pack updates it (:packupdate).
vim.pack.add(
    {
        {
            src = 'https://github.com/folke/lazy.nvim',
            version = vim.version.range('*')
        },
    },
    { confirm = false }
)

--------------------------------------------------------------------------------
--------------------------------------------------------------------------------
-- ACTUAL PLUGIN DECLARATIONS
--------------------------------------------------------------------------------
--------------------------------------------------------------------------------
require('lazy').setup(
    {
        { 'folke/lazy.nvim', pin = true },

        ----------------
        -- Navigation --
        ----------------
        {
            'nvim-tree/nvim-tree.lua',
            dependencies = {'nvim-tree/nvim-web-devicons'},
            opts = {}
        },
        {'majutsushi/tagbar'},
        {
            'nvim-telescope/telescope.nvim',
            dependencies = {'nvim-lua/plenary.nvim'}
        },
        require("plugins/wilder"),
        ----------------
        -- Appearance --
        ----------------
        { 'joshdick/onedark.vim', priority = 1000 },
        require("plugins.bufferline"),
        require("plugins.lualine"),
        ----------------
        ------ GIT -----
        ----------------
        require("plugins.diffview"),
        {
            'lewis6991/gitsigns.nvim',
            opts = {}
        },
        ----------------
        ---- CODING ----
        ----------------
        require("plugins.nvim-treesitter"),
        {'ludovicchabant/vim-gutentags'},
        {
            'mason-org/mason.nvim',
            opts = {}
        },
        {'mason-org/mason-lspconfig.nvim'},
        {'neovim/nvim-lspconfig'},
        {'hrsh7th/nvim-cmp'},
        {'hrsh7th/cmp-buffer'},
        {'hrsh7th/cmp-nvim-lsp'},
        {'hrsh7th/cmp-path'},
        {'hrsh7th/cmp-nvim-lua'},
        require("plugins.LuaSnip"),
        {'saadparwaiz1/cmp_luasnip'},
        ----------------
        --- DEBUGGING --
        ----------------
        {
            'rcarriga/nvim-dap-ui',
            dependencies = {
                'mfussenegger/nvim-dap',
                'nvim-neotest/nvim-nio'
            },
        },
        {
            'nvim-neotest/neotest',
            dependencies = {
                'nvim-neotest/nvim-nio',
                'nvim-lua/plenary.nvim',
                'antoinemadec/FixCursorHold.nvim',
                'nvim-treesitter/nvim-treesitter',
                'alfaix/neotest-gtest',
            },
        },
        ----------------
        --- LANGUAGES --
        ----------------
        require("plugins.render-markdown"),
        {'lervag/vimtex'},
        ----------------
        ----- MISC -----
        ----------------
        require("plugins.toggleterm"),
        {
            "simonwinther/cppman.nvim",
            version = "*",
            cmd = "CPPMan",
            dependencies = {
                "nvim-lua/plenary.nvim",
                "nvim-telescope/telescope.nvim",
            },
            opts = {picker = {provider = "telescope"}}
        },
    },
    {
        install = { colorscheme = { 'onedark' } },
        rocks = { enabled = false },
    }
)
