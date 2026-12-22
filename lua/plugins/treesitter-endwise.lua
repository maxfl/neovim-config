return {
    'RRethy/nvim-treesitter-endwise',
    dependencies = 'nvim-treesitter/nvim-treesitter',
    config=function()
        require'nvim-treesitter.config'.setup{
            endwise = {
                enable = true
            }
        }
    end
}

