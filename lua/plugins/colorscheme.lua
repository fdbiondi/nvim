function ColorMyPencils(color)
    color = color or "everforest"
    vim.cmd.colorscheme(color)
end

return {
    {
        "sainnhe/everforest",
        lazy = false,
        priority = 1000,
        config = function()
            vim.o.background = "dark"
            vim.g.everforest_background = "medium"
            vim.g.everforest_transparent_background = 0
            vim.g.everforest_enable_italic = 0
            vim.g.everforest_disable_italic_comment = 1
            vim.g.everforest_ui_contrast = "low"

            vim.api.nvim_create_autocmd("ColorScheme", {
                group = vim.api.nvim_create_augroup("EverforestStyles", { clear = true }),
                pattern = "everforest",
                callback = function()
                    -- Rose Pine's emphasis, keeping Everforest's resolved colors.
                    -- Italics stay disabled, as in our previous Rose Pine setup.
                    for _, group in ipairs({
                        "CursorLineNr", "ErrorMsg", "FloatTitle", "TabLineSel",
                        "Title", "WarningMsg", "Statement",
                        "@variable.builtin", "@variable.parameter.builtin",
                        "@constant.builtin", "@module.builtin", "@type.builtin",
                        "@attribute.builtin", "@function.builtin", "@markup.heading",
                    }) do
                        local highlight = vim.api.nvim_get_hl(0, { name = group, link = false })
                        highlight.bold = true
                        vim.api.nvim_set_hl(0, group, highlight)
                    end

                    vim.api.nvim_set_hl(0, "Directory", { fg = "#7fbbb3", bold = true })
                    vim.api.nvim_set_hl(0, "netrwDir", { link = "Directory" })
                    vim.api.nvim_set_hl(0, "netrwDirectorySlash", { link = "Directory" })
                end,
            })
            ColorMyPencils()
        end,
    },
    {
        "erikbackman/brightburn.vim",
        lazy = true,
    },

    {
        "vague2k/vague.nvim",
        lazy = true,
        config = function()
            -- NOTE: you do not need to call setup if you don't want to.
            require("vague").setup({
                -- optional configuration here
            })
        end
    },

    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = true,
        opts = {
            disable_background = true,
            styles = {
                italic = false,
            },
        },
    },

    {
        'briones-gabriel/darcula-solid.nvim',
        lazy = true,
        dependencies = 'rktjmp/lush.nvim'
    },
}
