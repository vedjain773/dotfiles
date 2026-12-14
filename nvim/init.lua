require("config.lazy")

require("nvim-tree").setup()

require('nvim-treesitter').setup {
  install_dir = vim.fn.stdpath('data') .. '/site'
}

require('nvim-treesitter').install { 'rust', 'javascript', 'zig', 'c' }

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })

vim.api.nvim_create_autocmd('FileType', {
  pattern = { '<filetype>' },
  callback = function() vim.treesitter.start() end,
})

vim.opt.number = true
vim.opt.relativenumber = true 

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.tabstop = 4      
vim.opt.softtabstop = 4 
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.termguicolors = true

vim.opt.fillchars = { vert = '│' }

vim.opt.showmode = false 

local mode_labels = {
  ['n']  = ' NORMAL ',
  ['i']  = ' INSERT ',
  ['v']  = ' VISUAL ',
  ['V']  = ' V-LINE ',
  ['\22'] = ' V-BLOCK ',
  ['c']  = ' COMMAND ',
  ['R']  = ' REPLACE ',
}

function SimpleStatusLine()
  if vim.bo.filetype == 'NvimTree' then
    return '%#StatusLineNC# EXPLORER '
  end

  local current_mode = vim.api.nvim_get_mode().mode
  local label = mode_labels[current_mode] or ' NORMAL '
  
  return '%#BoxyMode#' .. label .. '%#StatusLine#'
end

vim.opt.statusline = '%{%v:lua.SimpleStatusLine()%}%=%l:%c '

local mono_fg = "#1c1d21"
local mono_bg = "#e7e7e7"

vim.o.background = "light"
vim.api.nvim_set_hl(0, "Normal", { fg = mono_fg, bg = mono_bg })
vim.api.nvim_set_hl(0, "BoxyMode", { fg = mono_bg, bg = mono_fg, bold = true })
vim.api.nvim_set_hl(0, "StatusLine", { fg = mono_fg, bg = mono_bg })
vim.api.nvim_set_hl(0, "StatusLineNC", { fg = mono_fg, bg = mono_bg })

-- Accent colors that go with monochrome light (bg #e7e7e7, fg #1c1d21)
local c_fg = "#1c1d21"
local c_bg = "#e7e7e7"
local c_comment = "#6b6c73"
local c_string = "#3f6b4f"      -- muted green
local c_number = "#8a5a2b"      -- muted amber/brown
local c_keyword = "#2f4f6f"     -- muted blue
local c_fn = "#5b3f7a"          -- muted purple
local c_type = "#2f5f5a"        -- muted teal
local c_const = "#7a3f3f"       -- muted red
local c_dim = "#5a5b62"
local c_warn = "#8a6a1f"
local c_err = "#9a3f3f"

local function hl(g, o) vim.api.nvim_set_hl(0, g, o) end

hl("Normal", { fg = c_fg, bg = c_bg })
hl("NormalFloat", { fg = c_fg, bg = c_bg })
hl("BoxyMode", { fg = c_bg, bg = c_fg, bold = true })
hl("StatusLine", { fg = c_fg, bg = c_bg })
hl("StatusLineNC", { fg = c_dim, bg = c_bg })
hl("LineNr", { fg = c_dim, bg = c_bg })
hl("CursorLineNr", { fg = c_keyword, bg = c_bg, bold = true })
hl("SignColumn", { fg = c_dim, bg = c_bg })
hl("VertSplit", { fg = c_dim, bg = c_bg })
hl("WinSeparator", { fg = c_dim, bg = c_bg })
hl("Visual", { fg = c_fg, bg = "#d6d7dc" })
hl("Search", { fg = c_fg, bg = "#cfd8dc", bold = true })
hl("IncSearch", { fg = c_bg, bg = c_keyword, bold = true })
hl("Pmenu", { fg = c_fg, bg = "#dedee3" })
hl("PmenuSel", { fg = c_bg, bg = c_keyword, bold = true })
hl("PmenuSbar", { bg = "#dedee3" })
hl("PmenuThumb", { bg = c_dim })
hl("Folded", { fg = c_dim, bg = "#dedee3", italic = true })
hl("MatchParen", { fg = c_fn, bg = "#d6d7dc", bold = true })

-- Syntax (Vim groups)
hl("Comment", { fg = c_comment, italic = true })
hl("Constant", { fg = c_const })
hl("String", { fg = c_string })
hl("Character", { fg = c_string })
hl("Number", { fg = c_number })
hl("Boolean", { fg = c_number, bold = true })
hl("Float", { fg = c_number })
hl("Identifier", { fg = c_fg })
hl("Function", { fg = c_fn, bold = true })
hl("Statement", { fg = c_keyword, bold = true })
hl("Conditional", { fg = c_keyword, bold = true })
hl("Repeat", { fg = c_keyword, bold = true })
hl("Label", { fg = c_keyword, bold = true })
hl("Operator", { fg = c_fg })
hl("Keyword", { fg = c_keyword, bold = true })
hl("Exception", { fg = c_keyword, bold = true })
hl("PreProc", { fg = c_type })
hl("Include", { fg = c_type })
hl("Define", { fg = c_type })
hl("Macro", { fg = c_type })
hl("PreCondit", { fg = c_type })
hl("Type", { fg = c_type, italic = true })
hl("StorageClass", { fg = c_type, italic = true })
hl("Structure", { fg = c_type, italic = true })
hl("Typedef", { fg = c_type, italic = true })
hl("Special", { fg = c_fn })
hl("SpecialChar", { fg = c_string })
hl("Tag", { fg = c_fn })
hl("Delimiter", { fg = c_fg })
hl("SpecialComment", { fg = c_comment, italic = true })
hl("Todo", { fg = c_bg, bg = c_warn, bold = true })
hl("Error", { fg = c_err, bold = true })

-- Diagnostics
hl("DiagnosticError", { fg = c_err })
hl("DiagnosticWarn", { fg = c_warn })
hl("DiagnosticInfo", { fg = c_keyword })
hl("DiagnosticHint", { fg = c_type })

-- UI
hl("TelescopeSelection", { fg = c_fg, bg = "#d6d7dc", bold = true })
hl("NvimTreeNormal", { fg = c_fg, bg = c_bg })
hl("NvimTreeFolderName", { fg = c_keyword, bg = c_bg })
hl("NvimTreeRootFolder", { fg = c_fn, bg = c_bg, bold = true })

-- Treesitter
hl("@comment", { fg = c_comment, italic = true })
hl("@string", { fg = c_string })
hl("@string.escape", { fg = c_type })
hl("@character", { fg = c_string })
hl("@number", { fg = c_number })
hl("@boolean", { fg = c_number, bold = true })
hl("@constant", { fg = c_const })
hl("@constant.builtin", { fg = c_const, bold = true })
hl("@function", { fg = c_fn, bold = true })
hl("@function.call", { fg = c_fn })
hl("@function.builtin", { fg = c_fn, bold = true })
hl("@method", { fg = c_fn, bold = true })
hl("@method.call", { fg = c_fn })
hl("@keyword", { fg = c_keyword, bold = true })
hl("@keyword.return", { fg = c_keyword, bold = true })
hl("@keyword.function", { fg = c_keyword, bold = true })
hl("@conditional", { fg = c_keyword, bold = true })
hl("@repeat", { fg = c_keyword, bold = true })
hl("@operator", { fg = c_fg })
hl("@type", { fg = c_type, italic = true })
hl("@type.builtin", { fg = c_type, italic = true })
hl("@variable", { fg = c_fg })
hl("@variable.builtin", { fg = c_fn, italic = true })
hl("@parameter", { fg = c_fg, italic = true })
hl("@property", { fg = c_fg })
hl("@field", { fg = c_fg })
hl("@punctuation.delimiter", { fg = c_fg })
hl("@punctuation.bracket", { fg = c_fg })
hl("@tag", { fg = c_fn })
hl("@tag.attribute", { fg = c_type, italic = true })
