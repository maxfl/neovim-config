return {
    'christianrondeau/vim-base64',
    keys= {
        { "<leader>btoa", desc="Base64 encodes the visually selected string", mode="x"},
        { "<leader>atob", desc="Decodes the visually selected base64 string", mode="x"},
        -- { "<leader>btoa/", desc="Starts a command line for encoding a regex submatch", mode="n"},
        -- { "<leader>atob/", desc="Starts a command line for decoding a regex submatch", mode="n"},
    }
}
