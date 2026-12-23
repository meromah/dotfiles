require("core.plugins")
require("core.keymaps")
require("core.plugin_config.dirload")

vim.opt.termguicolors = true

-- Heavy box-drawing characters for split borders so the divider between
-- windows has some weight (its color is set in apply_custom_highlights below).
vim.opt.fillchars:append({
  vert = "┃",
  horiz = "━",
  horizup = "┻",
  horizdown = "┳",
  vertleft = "┫",
  vertright = "┣",
  verthoriz = "╋",
})

local function apply_custom_highlights()
  vim.api.nvim_set_hl(0, "CursorLine", { bg = "#2e3a4a" })

  -- Brighter variants of tokyonight's severity colors (its base error/info are
  -- muted), so text right under the underline stays legible against the dark
  -- background instead of blending in.
  local ok, tokyonight_colors = pcall(function()
    return require("tokyonight.colors").setup()
  end)
  local bright_fg = {
    Error = ok and tokyonight_colors.red or "#ff757f",
    Warn = ok and tokyonight_colors.yellow or "#ffc777",
    Info = ok and tokyonight_colors.cyan or "#86e1fc",
    Hint = ok and tokyonight_colors.teal or "#4fd6be",
  }

  -- tokyonight's comment color (#636da6 on moon) sits at only ~3.1:1 against the
  -- #222436 background. Kept on the palette's blue-grey hue, just lightened, so
  -- comments stay visibly subordinate to code text (#c8d3f5, ~10.3:1).
  -- Contrast ladder if this needs dialing:
  --   #737aa2 3.7:1 | #828bb8 4.6:1 | #949dc4 5.7:1 | #a2abd0 6.8:1 | #b0b9dc 7.9:1
  local comment_fg = "#a2abd0"
  local comment_hl = vim.api.nvim_get_hl(0, { name = "Comment", link = false })
  comment_hl.fg = comment_fg
  vim.api.nvim_set_hl(0, "Comment", comment_hl)

  -- Unused symbols (e.g. intelephense's "declared but not used" on a PHP
  -- variable). tokyonight paints these #444a73, only ~1.8:1 against the
  -- background. Lifted to stay readable while still dimmer than normal code.
  -- Contrast ladder if this needs dialing:
  --   #737aa2 3.7:1 | #828bb8 4.6:1 | #949dc4 5.7:1
  vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", { fg = "#828bb8" })

  -- The filename label at the bottom of each split. tokyonight paints unfocused
  -- windows with StatusLineNC fg #3b4261 on bg #1e2030 -- only ~1.6:1, which is
  -- effectively unreadable once a split loses focus (:vsplit / telescope <C-v>,
  -- <C-x>). Lift the unfocused label to a legible level and push the focused one
  -- brighter, so focus is still obvious from the gap rather than from one of the
  -- two labels being invisible.
  -- Contrast ladder against #1e2030 if this needs dialing:
  --   #565f89 2.6:1 | #737aa2 3.9:1 | #828bb8 4.9:1 | #949dc4 6.0:1 | #c8d3f5 10.8:1
  for name, fg in pairs({ StatusLine = "#c8d3f5", StatusLineNC = "#828bb8" }) do
    local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
    hl.fg = fg
    vim.api.nvim_set_hl(0, name, hl)
  end

  -- Tab names. tokyonight paints unfocused tabs with TabLine fg #3b4261 on
  -- #1e2030 -- only ~1.7:1. Unfocused tabs get legible text on a raised chip;
  -- the focused one gets bold white on a deeper blue. The blue is kept dark on
  -- purpose: the per-tab window count is drawn in Title's blue (#82aaff), which
  -- is invisible on tokyonight's own #82aaff TabLineSel background.
  vim.api.nvim_set_hl(0, "TabLine", { fg = "#b0b9dc", bg = "#2f334d" })
  vim.api.nvim_set_hl(0, "TabLineSel", { fg = "#ffffff", bg = "#364a82", bold = true })

  -- The line dividing side-by-side splits. tokyonight draws WinSeparator with
  -- fg #1b1d2b -- *darker* than the #222436 editor background -- so the split
  -- between :vsplit windows all but disappears. Give it a visible blue-grey
  -- from the same palette (paired with the heavy box-drawing chars set in
  -- fillchars above).
  -- Contrast ladder against #222436 if this needs dialing:
  --   #565f89 2.5:1 | #737aa2 3.7:1 | #828bb8 4.6:1 | #949dc4 5.7:1
  local sep_hl = vim.api.nvim_get_hl(0, { name = "WinSeparator", link = false })
  sep_hl.fg = "#737aa2"
  vim.api.nvim_set_hl(0, "WinSeparator", sep_hl)

  -- undercurl (curly underline) relies on extended terminal escape codes that
  -- aren't reliably supported through every terminal/multiplexer chain; plain
  -- underline renders consistently everywhere.
  for _, name in ipairs({ "Error", "Warn", "Info", "Hint" }) do
    local hl_name = "DiagnosticUnderline" .. name
    local hl = vim.api.nvim_get_hl(0, { name = hl_name, link = false })
    hl.undercurl = false
    hl.underline = true
    hl.fg = bright_fg[name]
    if hl.cterm then
      hl.cterm.undercurl = false
      hl.cterm.underline = true
    end
    vim.api.nvim_set_hl(0, hl_name, hl)
  end
end

vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = apply_custom_highlights,
})

-- core.plugins applies the colorscheme synchronously on startup, which fires
-- the ColorScheme event above before this autocmd is even registered. Apply
-- once here so the overrides take effect on the very first load too.
apply_custom_highlights()

-- vim.diagnostic.config({
--   virtual_text = true,
-- })

-- vim.keymap.set("n", "<C-k>", function()
--   vim.diagnostic.open_float(nil, {
--     focusable = false,
--     -- border = "rounded",
--     scope = "cursor",
--   })
-- end, { desc = "Show diagnostics under cursor" })

-- pop diagnostic info but running :lua print(vim.inspect(vim.diagnostic.config()))

vim.o.updatetime = 300

vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, {
      focusable = false,
      scope = "cursor",
    })
  end,
})



-- loading vimscripts below
local vimscrips_dir = vim.fn.stdpath("config") .. "/vimscripts"

for index, file in ipairs(vim.fn.glob(vimscrips_dir .. "/*.vim", false, true)) do
    vim.cmd.source(file)
end


