local parsers = {
    'bash',
    'c', 'cpp',
    'cmake',
    'dockerfile',
    'doxygen',
    'git_config', 'gitattributes', 'gitignore',
    'go', 'gomod', 'gosum', 'gotmpl',
    'html', 'css', 'javascript',
    'java', 'kotlin',
    'jinja', 'jinja_inline',
    'json', 'json5', 'jq', 'toml', 'yaml', 'xml',
    'latex',
    'lua',
    'markdown', 'markdown_inline', 'mermaid',
    'python',
    'regex',
    'rust',
    'sql',
    'ssh_config',
    'sway',
    'vim',

-- dockerfile, json, doxygen, c, gitconfig, gitattributes, gitignore, gomod, gosum, gotmpl, html, htmltags, jinja, jinja-inline, jq, json5, latex, kotlin, , mermaid, regex, , sql, ssh_config, , sway, toml, xml, yaml, css
}

local setup = {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    -- mason puts its bin directory, which holds the tree-sitter CLI, on PATH
    dependencies = { 'mason-org/mason.nvim' },
    config = function()
        local ts = require('nvim-treesitter')
        local can_build = vim.fn.executable('tree-sitter') == 1

        if can_build then
            local installed = ts.get_installed()
            local missing = vim.tbl_filter(function(lang)
                return not vim.list_contains(installed, lang)
            end, parsers)
            if #missing > 0 then
                ts.install(missing):wait(300000)
            end
        end

        -- highlight, installing the parser first if there is one to be had
        vim.api.nvim_create_autocmd('FileType', {
            callback = function(event)
                local lang = vim.treesitter.language.get_lang(event.match)
                if not lang or not vim.list_contains(ts.get_available(), lang) then
                    return
                end
                local function start()
                    if vim.api.nvim_buf_is_valid(event.buf) then
                        pcall(vim.treesitter.start, event.buf, lang)
                    end
                end
                if vim.list_contains(ts.get_installed(), lang) then
                    start()
                elseif can_build then
                    ts.install(lang):await(vim.schedule_wrap(start))
                end
            end,
        })
    end,
}

return setup
