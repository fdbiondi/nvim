return {
    'nvim-lualine/lualine.nvim',

    dependencies = { 'nvim-tree/nvim-web-devicons' },

    config = function()
        require("lualine").setup({
            options = {
                theme = "everforest",
            },
            sections = {
                lualine_c = {
                    {
                        "filename",
                        path = 1,
                    }
                },

                lualine_x = { "encoding", "filetype", },
                -- require('codex').status(),
            },
        })
    end
}
