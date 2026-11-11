-- Match directory suffixes separately from executable and symlink markers.
vim.cmd([[syntax match netrwDirectorySlash "/\ze\%(\s\{2,}\|$\)" contained containedin=netrwDir]])
vim.api.nvim_set_hl(0, "netrwDirectorySlash", { default = true, link = "Directory" })
