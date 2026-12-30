-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    vim.api.nvim_set_hl(0, "Pmenu", { bg = "#101010", fg = "#FFFFFF" })
    vim.api.nvim_set_hl(0, "PmenuSel", { bg = "#303030", fg = "#FFFFFF" })
    vim.api.nvim_set_hl(0, "PmenuSbar", { bg = "#181818" })
    vim.api.nvim_set_hl(0, "PmenuThumb", { bg = "#555555" })
  end,
})

-- LazyVim Autocmds
-- Classic Vim-inspired colors
-- Pure black background, no orange punctuation

local function classic_colors()
  local hl = vim.api.nvim_set_hl

  -- Color palette
  local black = "#000000"
  local white = "#FFFFFF"
  local green = "#98FB98"
  local yellow = "#FFFF00"
  local purple = "#FF80FF"
  local blue = "#87AFFF"
  local pink = "#FF9FAF"

  -- Editor background
  hl(0, "Normal", { fg = white, bg = black })
  hl(0, "NormalNC", { fg = white, bg = black })
  hl(0, "NormalFloat", { fg = white, bg = black })
  hl(0, "SignColumn", { bg = black })
  hl(0, "EndOfBuffer", { fg = black, bg = black })

  -- Traditional Vim syntax
  for _, group in ipairs({
    "Type",
    "StorageClass",
    "Structure",
    "Typedef",
  }) do
    hl(0, group, { fg = green })
  end

  for _, group in ipairs({
    "Statement",
    "Keyword",
    "Conditional",
    "Repeat",
  }) do
    hl(0, group, { fg = yellow })
  end

  for _, group in ipairs({
    "String",
    "Character",
    "Number",
    "Boolean",
  }) do
    hl(0, group, { fg = purple })
  end

  for _, group in ipairs({
    "Function",
    "Identifier",
    "Operator",
    "Delimiter",
    "Special",
    "SpecialChar",
  }) do
    hl(0, group, { fg = white })
  end

  -- Comments
  hl(0, "Comment", { fg = blue })

  -- Preprocessor
  for _, group in ipairs({
    "PreProc",
    "Include",
    "Define",
    "Macro",
  }) do
    hl(0, group, { fg = pink })
  end

  -- Tree-sitter: Types
  for _, group in ipairs({
    "@type",
    "@type.builtin",
    "@type.definition",
    "@keyword.type",
    "@storageclass",
    "@type.c",
    "@type.builtin.c",
    "@keyword.type.c",
  }) do
    hl(0, group, { fg = green })
  end

  -- Tree-sitter: Keywords
  for _, group in ipairs({
    "@keyword",
    "@keyword.return",
    "@keyword.conditional",
    "@keyword.repeat",
    "@keyword.modifier",
    "@keyword.return.c",
    "@keyword.conditional.c",
    "@keyword.repeat.c",
  }) do
    hl(0, group, { fg = yellow })
  end

  -- Tree-sitter: Functions and variables
  for _, group in ipairs({
    "@function",
    "@function.call",
    "@function.builtin",
    "@variable",
    "@variable.parameter",
    "@variable.member",
    "@function.c",
    "@function.call.c",
    "@variable.c",
    "@variable.parameter.c",
    "@variable.member.c",
  }) do
    hl(0, group, { fg = white })
  end

  -- Tree-sitter: Strings and numbers
  for _, group in ipairs({
    "@string",
    "@string.quoted",
    "@string.special",
    "@character",
    "@number",
    "@number.float",
    "@boolean",
    "@string.c",
    "@string.quoted.c",
    "@number.c",
  }) do
    hl(0, group, { fg = purple })
  end

  -- Tree-sitter: Comments and preprocessor
  hl(0, "@comment", { fg = blue })
  hl(0, "@comment.c", { fg = blue })
  hl(0, "@keyword.directive", { fg = pink })
  hl(0, "@keyword.directive.define", { fg = pink })
  hl(0, "@keyword.directive.c", { fg = pink })

  -- Remove orange from ALL punctuation and operators
  for _, group in ipairs({
    "@punctuation",
    "@punctuation.bracket",
    "@punctuation.delimiter",
    "@punctuation.special",
    "@operator",
    "@constructor",
    "@punctuation.bracket.c",
    "@punctuation.delimiter.c",
    "@punctuation.special.c",
    "@operator.c",
    "@constructor.c",
  }) do
    hl(0, group, { fg = white })
  end

  -- LSP semantic tokens: C/C++
  -- Prevent semantic highlighting from reintroducing
  -- unwanted colors for punctuation and operators.
  for _, group in ipairs({
    "@lsp.type.operator",
    "@lsp.type.operator.c",
    "@lsp.type.operator.cpp",
  }) do
    hl(0, group, { fg = white })
  end

  -- Autocomplete menu
  hl(0, "Pmenu", { fg = white, bg = "#101010" })
  hl(0, "PmenuSel", { fg = white, bg = "#303030" })
  hl(0, "PmenuSbar", { bg = "#181818" })
  hl(0, "PmenuThumb", { bg = "#555555" })

  -- Blink.cmp autocomplete
  hl(0, "BlinkCmpMenu", {
    fg = white,
    bg = "#101010",
  })
  hl(0, "BlinkCmpMenuSelection", {
    fg = white,
    bg = "#303030",
  })

  -- Line numbers
  hl(0, "LineNr", { fg = yellow, bg = black })
  hl(0, "CursorLineNr", { fg = yellow, bg = black })

  -- Cursor line and window separators
  hl(0, "CursorLine", { bg = black })
  hl(0, "WinSeparator", {
    fg = "#333333",
    bg = black,
  })

  -- Indentation guides
  hl(0, "SnacksIndent", { fg = "#333333" })
  hl(0, "SnacksIndentScope", { fg = "#555555" })
end

-- Apply colors whenever a theme loads
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = classic_colors,
})

-- Apply on startup
classic_colors()
