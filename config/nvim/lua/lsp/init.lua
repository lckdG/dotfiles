local lua_ls = require('lsp.lua_ls')
local roslyn = require('lsp.roslyn')
local clangd = require('lsp.clangd')
local pyright = require('lsp.pyright')
local ts_ls = require('lsp.ts_ls')
local gopls = require('lsp.gopls')
local cssls = require('lsp.cssls')
local unreal_angelscript = require('lsp.unreal_angelscript')

return {
    lua_ls = lua_ls,
    roslyn = roslyn,
    clangd = clangd,
    pyright = pyright,
    ts_ls = ts_ls,
    gopls = gopls,
    cssls = cssls,
    unreal_angelscript = unreal_angelscript,
}

