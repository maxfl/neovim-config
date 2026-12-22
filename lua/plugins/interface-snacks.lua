return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    keys = {
        {
            "<C-M-Space>",
            function()
                Snacks.picker()
            end,
            desc = "Snacks picker",
        },
        {
            "<C-Space>",
            function()
                Snacks.picker.buffers()
            end,
            desc = "Snacks picker",
        },
        {
            "<C-p>",
            function()
                Snacks.picker.smart()
            end,
            desc = "Snacks picker",
        },
        {
            "<Leader>]p",
            function()
                Snacks.picker.pickers()
            end,
            desc = "Snacks picker",
        },
        {
            "<Leader>]k",
            function()
                Snacks.picker.keymaps()
            end,
            desc = "Snacks picker",
        },
        {
            "<Leader>]v",
            function()
                Snacks.picker.vimtex_toc()
            end,
            desc = "Snacks vimtex",
            ft = "tex"
        },
        {
            "<Leader>gg",
            function()
                Snacks.lazygit()
            end,
            desc = "Lazygit",
        },
        {
            "<M-S-w>",
            function()
                Snacks.bufdelete.delete()
            end,
            silent = true,
        },
        { "<M-C-w>", "<CMD>bdelete<CR>", silent = true },
    },
    ---@type snacks.Config
    opts = {
        -- your configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
        bigfile = {
            enabled = true,
        },
        dashboard = {
            enabled = false,
        },
        explorer = {
            enabled = false,
        },
        indent = {
            enabled = true,
            only_current = true,
            char = "┊",
            only_scope = true,
            scope = {
                char = "┊",
                only_current = true,
            },
        },
        input = {
            enabled = false,
        },
        lazygit = {
            enabled = true,
        },
        picker = {
            enabled = true,
        },
        notifier = {
            enabled = true,
        },
        quickfile = {
            enabled = true,
        },
        scope = {
            enabled = false,
        },
        scroll = {
            enabled = false,
        },
        statuscolumn = {
            enabled = false,
        },
        toggle = {
            enabled = true,
        },
        words = {
            enabled = false,
        },
    },
}
