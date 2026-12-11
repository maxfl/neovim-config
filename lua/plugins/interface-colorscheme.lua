return {
    {
        "navarasu/onedark.nvim",
        enabled = true,
        lazy = false,
        priority = 1000,
        config = function()
            require("onedark").setup({
                style = "light"
            })
            require("onedark").load()
        end,
    },
    {
        "oskarnurm/koda.nvim",
        enabled = false,
        lazy = false,
        priority = 1000,
        config = function()
            require("koda").setup({
                theme = { dark = "moss", light = "glade" },
                transparent = true,
            })
            vim.cmd("colorscheme koda")
        end,
    },
}
