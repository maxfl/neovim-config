return {
    "ChrisGVE/docshelf.nvim",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-telescope/telescope.nvim" -- or, 'folke/snacks.nvim'
    },
    cmd = {
        "DocshelfSearch",
        "DocshelfInstall",
        "DocshelfOpen",
        "DocshelfFilter",
        "DocshelfAssignLanguage",
        "DocshelfUpdate",
        "DocshelfUninstall"
    },
    config = function()
        require("docshelf").setup(
        )
        -- Picker will be auto-detected. To select a picker of your choice explicitly you can set picker by the configuration option 'picker':
        -- require('docshelf').setup({picker = "snacks"})
        -- Possible options are 'ui_select', 'telescope', and 'snacks'
        -- With snacks, the picker layout defaults to the "telescope" preset. Any snacks layout preset name or layout table works:
        -- require('docshelf').setup({picker = "snacks", layout = "ivy_split"})
        -- You can change the keymap for following "local://" links by setting the configuration option 'follow_link_keymap' (default is "<C-]>"):
        -- require('docshelf').setup({follow_link_keymap = "<C-]>"})
        -- The names a source can be linked to, in three lists joined into one. Languages: Python, CPython, Rust, C, C++,
        -- C#, .NET, Java, TypeScript, JavaScript, Go, PHP, Ruby, Odin, Zig, Elixir, Kotlin, Swift, Dart, Scala, Haskell,
        -- Lua, Perl, R, Julia, Erlang, OCaml, Nim, Clojure, WebAssembly, HTML, CSS, Sass, Less, GraphQL, Vue, Svelte, SQL,
        -- PostgreSQL, SQLite, MS SQL, Bash, Zsh, Fish, PowerShell, TeX, LaTeX, BibTeX. Formats: Markdown, JSON, JSON5,
        -- YAML, TOML, Typst. Tools: Git, GitHub, Jujutsu, Docker, tmux, herdr, Neovim, Make, CMake, Homebrew, curl,
        -- ripgrep, fd, jq, SSH. Each SQL engine is its own name rather than a flavour of SQL, and LaTeX, TeX and BibTeX
        -- are distinct. For each list, 'add' extends it and 'only' replaces it. A name can carry aliases that match it too:
        -- require('docshelf').setup({languages = {add = {"Fortran", "Prolog"}}, tools = {add = {{"Kubernetes", aliases = {"k8s"}}}}})
        -- In the DocshelfFilter picker, the key that sets the language of the source under the cursor (false unbinds it):
        -- require('docshelf').setup({assign_key = "<c-e>"})
        -- Async work (page conversion during an install, registry searches) runs 4 jobs at once; 'workers' changes that (installs still run one at a time):
        -- require('docshelf').setup({workers = 8})
        -- Every documentation source is on. Switching one off by its origin only removes it from the install picker; docs already installed from it stay readable and keep updating:
        -- require('docshelf').setup({sources = {["devdocs.io"] = false}})
    end,
    keys = {
        -- A capital letter is the same thing over every source, ignoring the
        -- filter without clearing it.
        {
            "<leader>sad",
            "<cmd>DocshelfOpen<cr>",
            desc = "Search Api Doc"
        },
        {
            "<leader>saD",
            "<cmd>DocshelfOpen!<cr>",
            desc = "Search Api Doc (all sources)"
        },
        {
            "<leader>sas",
            "<cmd>DocshelfSearch<cr>",
            desc = "Grep Api Docs"
        },
        {
            "<leader>saS",
            "<cmd>DocshelfSearch!<cr>",
            desc = "Grep Api Docs (all sources)"
        },
        {
            "<leader>saf",
            "<cmd>DocshelfFilter<cr>",
            desc = "Filter Api Docs"
        },
        {
            "<leader>saF",
            "<cmd>DocshelfFilter!<cr>",
            desc = "Clear the Api Docs filter"
        },
        {
            "<leader>sai",
            "<cmd>DocshelfInstall<cr>",
            desc = "Install Api Docs"
        },
        {
            "<leader>saI",
            "<cmd>DocshelfInstall!<cr>",
            desc = "Install Api Docs (all languages)"
        }
    }
}