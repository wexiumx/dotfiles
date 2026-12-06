local groups = {
  "Normal", "NormalNC", "NormalFloat", "FloatBorder",
  "SignColumn", "EndOfBuffer", "LineNr", "CursorLineNr",
  "TelescopeNormal", "TelescopeBorder",
}

local function transparent()
  for _, g in ipairs(groups) do
    local hl = vim.api.nvim_get_hl(0, { name = g, link = false })
    hl.bg = nil
    hl.ctermbg = nil
    vim.api.nvim_set_hl(0, g, hl)
  end
end

transparent()

-- re-apply whenever the colorscheme is reloaded (e.g. Noctalia palette change)
vim.api.nvim_create_autocmd("ColorScheme", { callback = transparent })

