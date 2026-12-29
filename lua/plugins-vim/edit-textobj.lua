return {
    { -- &
        "kana/vim-textobj-user",
        keys = {
            { "i&", mode = { "x", "o" }, desc="tex table cell", ft="tex" },
            { "a&", mode = { "x", "o" }, desc="tex table cell", ft="tex" },
        },
        config = function()
            vim.fn["textobj#user#plugin"]("mylatex", {
                ["latex-amp"] = {
                    pattern = {
                        [[\(&\|^\)\s*]],
                        [[\s*\(&\|\\\\\)]],
                    },
                    ["select-a"] = "a&",
                    ["select-i"] = "i&",
                },
            })
        end,
    },
    {
        "kana/vim-textobj-line",
        dependencies = "kana/vim-textobj-user",
        keys = {
            { "il", mode = { "x", "o" }, desc = "line" },
            { "al", mode = { "x", "o" }, desc = "line" },
        },
    },
    {
        "rhysd/vim-textobj-continuous-line",
        dependencies = "kana/vim-textobj-user",
        keys = {
            { "iv", mode = { "x", "o" }, desc = "continuous line" },
            { "av", mode = { "x", "o" }, desc = "continuous line" },
        },
    },
    -- {
    --     "kana/vim-textobj-indent",
    --     dependencies = "kana/vim-textobj-user",
    --     keys = {
    --         { "ii", mode = { "x", "o" }, desc = "indent" },
    --         { "ai", mode = { "x", "o" }, desc = "indent" },
    --         { "iI", mode = { "x", "o" }, desc = "indent" },
    --         { "aI", mode = { "x", "o" }, desc = "indent" },
    --     },
    -- },
    -- {
    --     "jceb/vim-textobj-uri",
    --     dependencies = "kana/vim-textobj-user",
    --     keys = {
    --         { "iU", mode = { "x", "o" }, desc = "uri" },
    --         { "aU", mode = { "x", "o" }, desc = "uri" },
    --     },
    -- },
    -- {
    --     "glts/vim-textobj-indblock",
    --     dependencies = "kana/vim-textobj-user",
    --     keys = {
    --         { "io", mode = { "x", "o" }, desc = "indent block" },
    --         { "ao", mode = { "x", "o" }, desc = "indent block" },
    --     },
    -- },
    -- {
    --     "kana/vim-textobj-datetime",
    --     dependencies = "kana/vim-textobj-user",
    --     keys = {
    --         { "ida", mode = { "x", "o" }, desc = "date" },
    --         { "ada", mode = { "x", "o" }, desc = "date" },
    --         { "idf", mode = { "x", "o" }, desc = "date" },
    --         { "adf", mode = { "x", "o" }, desc = "date" },
    --         { "idt", mode = { "x", "o" }, desc = "date" },
    --         { "adt", mode = { "x", "o" }, desc = "date" },
    --         { "idz", mode = { "x", "o" }, desc = "date" },
    --         { "adz", mode = { "x", "o" }, desc = "date" },
    --     },
    -- },
    {
        "kana/vim-textobj-entire",
        dependencies = "kana/vim-textobj-user",
        keys = {
            { "iE", "<Plug>(textobj-entire-i)", mode = { "x", "o" }, desc = "entire file" },
            { "aE", "<Plug>(textobj-entire-a)", mode = { "x", "o" }, desc = "entire file" },
        },
        init = function()
            vim.g.textobj_entire_no_default_key_mappings = true
        end,
    },
    {
        "glts/vim-textobj-comment",
        dependencies = "kana/vim-textobj-user",
        init = function()
            vim.g.textobj_comment_no_default_key_mappings = true
        end,
        keys = {
            { "ic", "<Plug>(textobj-comment-i)", mode = { "x", "o" }, desc = "comment", ft={"python", "lua", "cpp"} },
            { "ac", "<Plug>(textobj-comment-a)", mode = { "x", "o" }, desc = "comment", ft={"python", "lua", "cpp"} },
            { "Ic", "<Plug>(textobj-comment-i)", mode = { "x", "o" }, desc = "comment" },
            { "Ac", "<Plug>(textobj-comment-a)", mode = { "x", "o" }, desc = "comment" },
        },
    },
    {
        "sgur/vim-textobj-parameter",
        dependencies = "kana/vim-textobj-user",
        keys = {
            { "I@", "<Plug>(textobj-parameter-i)", mode = { "x", "o" }, desc = "parameter", ft={"python", "lua", "cpp"} },
            { "A@", "<Plug>(textobj-parameter-i)", mode = { "x", "o" }, desc = "parameter", ft={"python", "lua", "cpp"} },
        },
        init = function()
            vim.g.textobj_parameter_no_default_key_mappings = true
        end,
    },
    { -- _
        "thinca/vim-textobj-between",
        dependencies = "kana/vim-textobj-user",
        keys = {
            { "i_", "<Plug>(textobj-between-i)", mode = { "x", "o" }, desc = "between" },
            { "a_", "<Plug>(textobj-between-a)", mode = { "x", "o" }, desc = "between" },
        },
        init = function()
            vim.g.textobj_between_no_default_key_mappings = true
        end,
    },
}
