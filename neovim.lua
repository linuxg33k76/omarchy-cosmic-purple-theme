return {
    {
        "bjarneo/aether.nvim",
        branch = "v2",
        name = "aether",
        priority = 1000,
        opts = {
            transparent = false,
            colors = {
                -- Background colors
                bg = "#01020E",
                bg_dark = "#01020E",
                bg_highlight = "#454daf",

                -- Foreground colors
                -- fg: Object properties, builtin types, builtin variables, member access, default text
                fg = "#f7fcff",
                -- fg_dark: Inactive elements, statusline, secondary text
                fg_dark = "#A2D6F8",
                -- comment: Line highlight, gutter elements, disabled states
                comment = "#454daf",

                -- Accent colors
                -- red: Errors, diagnostics, tags, deletions, breakpoints
                red = "#f03788",
                -- orange: Constants, numbers, current line number, git modifications
                orange = "#fc87ba",
                -- yellow: Types, classes, constructors, warnings, numbers, booleans
                yellow = "#f74fb4",
                -- green: Comments, strings, success states, git additions
                green = "#5ACFFD",
                -- cyan: Parameters, regex, preprocessor, hints, properties
                cyan = "#32AFF3",
                -- blue: Functions, keywords, directories, links, info diagnostics
                blue = "#7977df",
                -- purple: Storage keywords, special keywords, identifiers, namespaces
                purple = "#ea76ef",
                -- magenta: Function declarations, exception handling, tags
                magenta = "#f9c6fb",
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
