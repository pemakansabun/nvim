return {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    name = "ibl",
    ---@type ibl.config
    opts = {
        indent = {
            char = "│",
        },
        scope = {
            enabled = true,
            show_start = true,
            show_end = false,
        },
    },
    config = function(_, opts)
        -- This sets up the plugin with the options defined above
        require("ibl").setup(opts)
    end,
}
