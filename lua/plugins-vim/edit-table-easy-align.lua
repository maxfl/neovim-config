return {
    "junegunn/vim-easy-align",
    cmd = { "EasyAlign", "LiveEasyAlign" },
    keys = {
        { "<leader>ea", "<Plug>(LiveEasyAlign)", silent = true, mode = "x", desc = "Live easy align" },
        { "<leader>eA", "<Plug>(EasyAlign)", silent = true, mode = "x", desc = "easy align" },
        {
            "<leader>et",
            '<CMD>let p=getpos(".")<CR>vie:EasyAlign * & { "ignore_groups": [] } <CR><CMD>call setpos(".", p)<CR>',
            silent = true,
            mode = "n",
            desc = "easy align tex",
            ft = "tex"
        },
        -- {
        --     "<leader>es",
        --     '<CMD>let p=getpos(".")<CR>vaE:EasyAlign *\\ <CR><CMD>call setpos(".", p)<CR>',
        --     silent = true,
        --     mode = "n",
        --     desc = "easy align ?",
        -- },
        -- {
        --     "<leader>e--",
        --     '<CMD>let p=getpos(".")<CR>vaE:EasyAlign */ -- /<CR><CMD>call setpos(".", p)<CR>',
        --     silent = true,
        --     mode = "n",
        --     desc = "easy align ?",
        -- },
        {
            "<leader>et",
            ":EasyAlign * &<CR>",
            silent = true,
            mode = "x",
            desc = "easy align tex",
            ft = "tex"
        },
        -- {
        --     "<leader>es",
        --     ":EasyAlign *\\ <CR>",
        --     silent = true,
        --     mode = "x"
        -- },
        -- {
        --     "<leader>e--",
        --     ":EasyAlign */ -- /<CR>",
        --     silent = true,
        --     mode = "x"
        -- },
    },
}
