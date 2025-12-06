function ColorScheme(color)
	color = color or "moonfly"
	vim.cmd.colorscheme(color)

	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

return {
    {
        'bluz71/vim-moonfly-colors',
        name = 'moonfly',
        lazy = false, -- make sure we load this during startup if it is your main colorscheme
        priority = 1000, -- make sure to load this before all the other start plugins
        config = function()
        -- Set the colorscheme
        -- The following two lines make the background transparent
        -- Feel free to comment them out if you don't want transparency
        vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
        vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
        
        ColorScheme() 
        end,
    }
}
