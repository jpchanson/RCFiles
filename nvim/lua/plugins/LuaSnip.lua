local setup = {
    'L3MON4D3/LuaSnip',
    config = function()
        require('luasnip').filetype_extend('all', {'_'})
        require('luasnip.loaders.from_snipmate').lazy_load()
    end,
}

return setup
