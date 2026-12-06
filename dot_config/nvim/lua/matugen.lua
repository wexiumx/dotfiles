 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#131312',
    base01 = '#20201e',
    base02 = '#2a2a28',
    base03 = '#909288',
    base04 = '#c6c7bd',
    base05 = '#e5e2de',
    base06 = '#e5e2de',
    base07 = '#e5e2de',
    base08 = '#ffb4ab',
    base09 = '#b4ccc4',
    base0A = '#c6c8ba',
    base0B = '#c1caae',
    base0C = '#b4ccc4',
    base0D = '#c1caae',
    base0E = '#c6c8ba',
    base0F = '#e2e4d6',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e5e2de',          bg = '#131312' })
  hi('TelescopeBorder',         { fg = '#909288',             bg = '#131312' })
  hi('TelescopePromptNormal',   { fg = '#e5e2de',          bg = '#131312' })
  hi('TelescopePromptBorder',   { fg = '#909288',             bg = '#131312' })
  hi('TelescopePromptPrefix',   { fg = '#c1caae',             bg = '#131312' })
  hi('TelescopePromptCounter',  { fg = '#c6c7bd',  bg = '#131312' })
  hi('TelescopePromptTitle',    { fg = '#131312',             bg = '#c1caae' })
  hi('TelescopePreviewTitle',   { fg = '#131312',             bg = '#c6c8ba' })
  hi('TelescopeResultsTitle',   { fg = '#131312',             bg = '#b4ccc4' })
  hi('TelescopeSelection',      { fg = '#e5e2de',          bg = '#2a2a28' })
  hi('TelescopeSelectionCaret', { fg = '#c1caae',             bg = '#2a2a28' })
  hi('TelescopeMatching',       { fg = '#c1caae',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e5e2de',          bg = '#131312' })
  hi('MiniPickBorder',         { fg = '#909288',             bg = '#131312' })
  hi('MiniPickPrompt',   { fg = '#e5e2de',          bg = '#131312' })
  hi('MiniPickPromptPrefix',   { fg = '#c1caae',             bg = '#131312' })
  hi('MiniPickBorderText',    { fg = '#131312',             bg = '#c1caae' })
  hi('MiniPickMatchCurrent',      { fg = '#e5e2de',          bg = '#2a2a28' })
  hi('MiniPickPromptCaret', { fg = '#c1caae',             bg = '#2a2a28' })
  hi('MiniPickMatchRanges',       { fg = '#c1caae',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
