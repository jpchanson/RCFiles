local setup = {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = {
        'nvim-treesitter/nvim-treesitter',
        'nvim-tree/nvim-web-devicons'
    },
    opts = {
        render_modes = {'n', 'c', 't', 'v', 'i', 'r'},
        code = {
            render_modes = true,
            width = 'block',
            border = 'thin',
            highlight_language = 'RenderMarkdownCodeLanguage',
        },
        heading = {
            render_modes = true,
            width = 'block'
        }
    },
}

vim.api.nvim_set_hl(0, "RenderMarkdownCode", {
    bg = "#152314"
})
vim.api.nvim_set_hl(0, "RenderMarkdownCodeBorder", {
    bg = "#002000"
})
vim.api.nvim_set_hl(0, "RenderMarkdownCodeInfo", {
    fg = "#abb2bf",
    bg = "#1e222a",
    italic = true
})
vim.api.nvim_set_hl(0, "RenderMarkdownCodeLanguage", {
    fg = "#b7f902",
    italic = true
})
vim.api.nvim_set_hl(0, "RenderMarkdownCodeFallback", {
    fg = "#61afef",
    bg = "#1e222a"
})
vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", {
    fg = "#98c379",
    bg = "#282c34"
})

return setup
