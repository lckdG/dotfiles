-- NOTE: Windows path only, should be generalized for cross-platform use
local lsp_dir = vim.fn.expand("~/lsp/vscode-unreal-angelscript/language-server/dist/server.js")

return {
    cmd = { "node", lsp_dir, "--stdio" },
    filetypes = { "angelscript" },
    root_markers = { "Script", ".uproject", ".git", "compile_commands.json" },
}
