---
-- global config
---
require('mason-lspconfig').setup({
    ensure_installed = {
--        "clangd",
        "cmake",
        "lua_ls",
        "gopls",
        "pylsp",
    }
})

---
-- LSP Servers
---
-- applies to every server
vim.lsp.config('*', {
    capabilities = require('cmp_nvim_lsp').default_capabilities()
})

vim.lsp.config('lua_ls', {
    settings = {
        Lua = {
            diagnostics = {
                globals = { 'vim' }
            }
        }
    }
})

vim.lsp.config('pylsp', {
    init_options = {
        usePlaceholders = true
    },
    flags = {
        debounce_text_changes = 75
    },
    settings = {
        pylsp = {
            plugins = {
                pycodestyle = {
                    ignore = {'E501'},
                    maxLineLength = 100,
                }
            }
        }
    }
})

vim.lsp.enable({'clangd', 'cmake-language-server','lua_ls','pylsp'})

---
-- Diagnostics
---
vim.diagnostic.config({
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = ' ',
            [vim.diagnostic.severity.WARN] = ' ',
            [vim.diagnostic.severity.HINT] = '⚑',
            [vim.diagnostic.severity.INFO] = ' ',
        }
    },
    severity_sort = true,
    underline = true,
    update_in_insert = true,
    float = {
        border = 'rounded',
        source = true,
        header = '',
        prefix = '',
    },
    virtual_text = true
})
