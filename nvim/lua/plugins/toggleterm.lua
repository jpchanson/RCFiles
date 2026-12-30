local setup = {
    'akinsho/toggleterm.nvim',
    version = '*',
    opts = {
        shade_terminals = false,
        shade_filetypes = {"none", "fzf"},
        winbar = {
            enabled = true,
            name_formatter = function(term)
                return term.name
            end
        },
    },
}

return setup
