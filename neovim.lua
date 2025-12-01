return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#121212", -- Default background
                base01 = "#9e9e9e", -- Lighter background (status bars)
                base02 = "#121212", -- Selection background
                base03 = "#9e9e9e", -- Comments, invisibles
                base04 = "#ffffff", -- Dark foreground
                base05 = "#ffffff", -- Default foreground
                base06 = "#ffffff", -- Light foreground
                base07 = "#ffffff", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#ce9997", -- Variables, errors, red
                base09 = "#dba5a3", -- Integers, constants, orange
                base0A = "#ce8678", -- Classes, types, yellow
                base0B = "#e09a5c", -- Strings, green
                base0C = "#6887b6", -- Support, regex, cyan
                base0D = "#8484c3", -- Functions, keywords, blue
                base0E = "#c498cd", -- Keywords, storage, magenta
                base0F = "#e9c1b9", -- Deprecated, brown/yellow
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
