local options = {
    themable = true,
    diagnostics = "nvim_lsp",
    separator_style = "slope",
    show_tab_indicators = true,
    tab_size = 10,

    numbers = function(opts)
        return tostring(opts.id)
    end,

    diagnostics_indicator = function(count, level)
        local icon = level:match("error") and " " or " "
        return icon .. count
    end,
}

local setup = {
    'akinsho/bufferline.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
        require('bufferline').setup {
            options = options,
            highlights = {
                buffer_selected = {fg = '#b7f902', underline = true},
                buffer_visible = {fg = '#5d7f01', bold = true, italic = true},
                background = {fg = '#965F00'},
                numbers_selected = {fg = '#00FFFF'},
                numbers_visible = {fg = '#00FFFF'},
                numbers = {fg = '#965F00'},
                close_button_selected = {fg = '#00FFFF'},
                close_button_visible = {fg = '#00FFFF'},
                close_button = {fg = '#965F00'},
            }
        }
    end,
}

return setup
