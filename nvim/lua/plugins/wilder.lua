local setup = {
    'gelguy/wilder.nvim',

    build = function()
        if vim.fn.has('python3') == 1 then
            vim.cmd('UpdateRemotePlugins')
        end
    end,

    config = function()
        local wilder = require('wilder')
        wilder.setup({modes = {':', '/', '?'}})

        -- the better fuzzy matching needs the python provider (pynvim)
        local has_python = vim.fn.has('python3') == 1

        local search_pipeline
        if has_python then
          search_pipeline = wilder.search_pipeline({
            pattern = wilder.python_fuzzy_pattern(),
            sorter = wilder.python_difflib_sorter(),
            engine = 're',
          })
        else
          search_pipeline = wilder.vim_search_pipeline()
        end

        -- wilder errors on commands completed by a Lua function (:Lazy, :Gitsigns),
        -- so ask Neovim for the completions of those instead
        local function lua_command_completion(_, cmdline)
          local ok, parsed = pcall(vim.api.nvim_parse_cmd, cmdline, {})
          if not ok or not cmdline:find('%s') then
            return false
          end

          local command = vim.api.nvim_buf_get_commands(0, {})[parsed.cmd]
            or vim.api.nvim_get_commands({})[parsed.cmd]
          if not command or type(command.complete) ~= 'function' then
            return false
          end

          local before_last_word = cmdline:match('^(.*%s)')
          return {
            value = vim.fn.getcompletion(cmdline, 'cmdline'),
            replace = { function(_, completion) return before_last_word .. completion end },
          }
        end

        wilder.set_option('pipeline', {
          wilder.branch(
            { lua_command_completion },
            wilder.cmdline_pipeline({
                language = 'vim',
                fuzzy = has_python and 2 or 1,
            }),
            search_pipeline
          ),
        })

        local highlighters = { wilder.basic_highlighter() }
        if has_python then
          vim.list_extend(highlighters, {
            wilder.pcre2_highlighter(),
            wilder.lua_fzy_highlighter(),
          })
        end

        local popupmenu_renderer = wilder.popupmenu_renderer(
          wilder.popupmenu_border_theme({
            highlights = {
                border = 'Normal',
                accent = wilder.make_hl('WilderAccent', 'Pmenu', {{a = 1}, {a = 1}, {foreground = '#f4468f'}}),
            },
            border = 'double',
            highlighter = highlighters,
            left = {
              ' ',
              wilder.popupmenu_devicons(),
              wilder.popupmenu_buffer_flags({
                flags = ' a + ',
                icons = {['+'] = '', a = '', h = ''},
              }),
            },
            right = {
              ' ',
              wilder.popupmenu_scrollbar(),
            },
            plumblend = 5,
          })
        )

        local wildmenu_renderer = wilder.wildmenu_renderer({
          highlighter = highlighters,
          separator = ' 🌀 ',
          left = {'', wilder.wildmenu_spinner(), '❱❱❱❱❱❱❱❱ '},
          right = {' ', wilder.wildmenu_index()},
          highlights = {
            accent = wilder.make_hl('WilderAccent', 'Pmenu', {{a = 1}, {a = 1}, {foreground = '#f4468f'}}),
          },
          plumblend = 0,
        })

        wilder.set_option('renderer', wilder.renderer_mux({
          [':'] = popupmenu_renderer,
          ['/'] = wildmenu_renderer,
          ['?'] = wildmenu_renderer,
          substitute = wildmenu_renderer,
        }))
    end
}

return setup
