return {
    -- https://github.com/noctalia-dev/community-templates/blob/main/neovim/README.md
    -- https://github.com/RRethy/base16-nvim/blob/master/README.md
    "RRethy/base16-nvim",
    lazy = false,
    priority = 1000, -- load before other plugins so highlights are set first
    config = function()
        -- lua/matugen.lua is generated (and overwritten) by Noctalia; requiring it
        -- also registers the SIGUSR1 live-reload handler.
        local ok, matugen = pcall(require, "matugen")
        if ok then
            matugen.setup()
        else
            vim.cmd.colorscheme("base16-tokyo-night-dark") -- fallback if Noctalia hasn't generated it
        end
    end,
}
