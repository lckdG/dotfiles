vim.filetype.add {
    extension = {
        shader = 'glsl',
        cginc = 'glsl',
        hlsl = 'glsl',
        as = 'angelscript',
    },
    pattern = {
        ['.*%.Jenkinsfile'] = 'groovy',
    },
    filename = {
        ['.clangd'] = 'yaml',
    }
}

local ft_augroup = vim.api.nvim_create_augroup('ft_settings', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
    pattern = "dart",
    group = ft_augroup,
    callback = function ()
        vim.opt_local.tabstop = 2
        vim.opt_local.softtabstop = 2
        vim.opt_local.shiftwidth = 2
        vim.opt_local.expandtab = true
    end
})

vim.api.nvim_create_autocmd('FileType', {
    pattern = "yaml",
    group = ft_augroup,
    callback = function ()
        local tail = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":t")
        vim.opt_local.expandtab = tail ~= ".clangd"
    end
})

vim.api.nvim_create_autocmd('FileType', {
    pattern = { "c", "cpp", "h", "hpp" },
    group = ft_augroup,
    callback = function ()
        vim.opt_local.ft = "cpp"
        vim.opt_local.expandtab = false
    end
})

local angelscript_au = vim.api.nvim_create_augroup('angelscript_augroup', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
    pattern = "angelscript",
    group = angelscript_au,
    callback = function (ev)
        vim.opt_local.expandtab = false

        -- NOTE: We are using the closest treesitter grammar to AngelScript
        -- Can be migrated to AngelScript TS later
        vim.treesitter.start(ev.buf, "cpp")
    end
})
