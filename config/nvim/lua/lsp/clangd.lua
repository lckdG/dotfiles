return {
    cmd = {
        "clangd",
        "--background-index",
        "-j=24",
        "--pch-storage=memory",
        -- "--clang-tidy",
        "--header-insertion=iwyu",
        "--completion-style=detailed",
        "--enable-config",
        "--background-index-priority=normal",
    },
    init_options = {
        fallbackFlags = { '-std=c++20' },
    },
}
