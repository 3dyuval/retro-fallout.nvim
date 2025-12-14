-- Retro Fallout: Pip-Boy inspired Neovim theme
-- Colors defined in options.lua (bg/highlight/dimmed/neutral), overridable via setup()
local M = {}

local default_options = require("retro-fallout.options")
local ok, colortweak = pcall(require, "colortweak.color")

M.options = vim.deepcopy(default_options)

local function resolve_color(default, override)
  if override == nil then
    return default
  elseif type(override) == "string" then
    return override
  elseif type(override) == "table" and ok then
    return colortweak.transform(default, override)
  end
  return default
end

local function merge_colors(defaults, overrides)
  if not overrides then return defaults end
  local result = {}
  for group, colors in pairs(defaults) do
    result[group] = {}
    for key, default_color in pairs(colors) do
      local override = overrides[group] and overrides[group][key]
      result[group][key] = resolve_color(default_color, override)
    end
  end
  return result
end

local function build_colors(opts)
  return {
    bg0 = opts.bg.darkest,
    bg1 = opts.bg.normal,
    bg2 = opts.bg.highlight,
    bg3 = opts.bg.visual,
    fg0 = opts.dimmed.fg,
    fg1 = opts.neutral.fg,
    fg2 = opts.highlight.fg,
    green = opts.highlight.green,
    green_light = opts.highlight.green_light,
    green_muted = opts.dimmed.green,
    green_dark = opts.dimmed.green_dark,
    teal = opts.dimmed.teal,
    teal_dark = opts.highlight.teal,
    purple = opts.dimmed.purple,
    blue = opts.highlight.blue,
    amber = opts.dimmed.amber,
    yellow = opts.dimmed.yellow,
    yellow_bright = opts.highlight.yellow,
    yellow_muted = opts.dimmed.yellow_muted,
    dark_muted = opts.dimmed.dark_muted,
    line_nr = opts.neutral.line_nr,
    cursor_line = opts.bg.cursor_line,
  }
end

M.colors = build_colors(M.options)

---@class RetroFalloutStyles
---@field comments? { italic?: boolean, bold?: boolean }
---@field keywords? { italic?: boolean, bold?: boolean }
---@field functions? { italic?: boolean, bold?: boolean }
---@field variables? { italic?: boolean, bold?: boolean }

---@class RetroFalloutIntegrations
---@field treesitter? boolean
---@field lsp? boolean
---@field telescope? boolean
---@field nvim_tree? boolean
---@field gitsigns? boolean
---@field snacks? boolean
---@field mini? boolean
---@field which_key? boolean
---@field indent_blankline? boolean

---@class RetroFalloutColors
---@field bg? { darkest?: string, normal?: string, highlight?: string, visual?: string, cursor_line?: string }
---@field highlight? { fg?: string, green?: string, green_light?: string, teal?: string, yellow?: string, blue?: string }
---@field dimmed? { fg?: string, green?: string, green_dark?: string, teal?: string, purple?: string, amber?: string, yellow?: string, yellow_muted?: string, dark_muted?: string }
---@field neutral? { fg?: string, line_nr?: string }

---@class RetroFalloutConfig
---@field transparent? boolean
---@field dim_inactive? boolean
---@field dim_snacks_bg? boolean
---@field terminal_colors? boolean
---@field styles? RetroFalloutStyles
---@field integrations? RetroFalloutIntegrations
---@field colors? RetroFalloutColors
---@field highlights? table<string, vim.api.keyset.highlight>
---@field ft? table<string, { h?: number, s?: number, l?: number }>

---@type RetroFalloutConfig
local default_config = {
  transparent = false,
  dim_inactive = false,
  dim_snacks_bg = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = { bold = false },
    functions = { bold = true },
    variables = {},
  },
  integrations = {
    treesitter = true,
    lsp = true,
    telescope = true,
    nvim_tree = true,
    gitsigns = true,
    snacks = true,
    mini = true,
    which_key = true,
    indent_blankline = true,
  },
  colors = {},
  highlights = {},
}

M.config = vim.deepcopy(default_config)

---@param user_opts RetroFalloutConfig|fun(defaults: table): RetroFalloutConfig
function M.setup(user_opts)
  if type(user_opts) == "function" then
    user_opts = user_opts(default_options)
  end
  user_opts = user_opts or {}
  M.config = vim.tbl_deep_extend("force", vim.deepcopy(default_config), user_opts)
  M.options = merge_colors(default_options, user_opts.colors)
  M.colors = build_colors(M.options)

  if user_opts.ft and ok then
    local colortweak = require("colortweak")
    colortweak.setup({
      ["retro-fallout"] = {
        ft = user_opts.ft,
      },
    })
  end
end

local function style(base, style_opts)
  return vim.tbl_extend("force", base, style_opts or {})
end

local function get_highlights()
  local c = M.colors
  local cfg = M.config
  local s = cfg.styles

  local trans = cfg.transparent
  local dim = cfg.dim_inactive

  local bg = trans and "NONE" or c.bg1
  local bg_nc = dim and c.bg0 or bg
  local bg_float = c.bg0
  local bg_highlight = c.bg2
  local bg_visual = c.bg3
  local bg_snacks = cfg.dim_snacks_bg and c.bg0 or bg

  local hl = {
    Normal = { fg = c.fg2, bg = bg },
    NormalNC = { fg = c.fg1, bg = bg_nc },
    NormalFloat = { fg = c.fg2, bg = bg_float },
    FloatBorder = { fg = c.fg0, bg = bg_float },
    ColorColumn = { bg = bg_highlight },
    Cursor = { fg = c.bg1, bg = c.fg1 },
    CursorLine = { bg = c.cursor_line },
    CursorLineNr = { fg = c.green_light, bold = true },
    LineNr = { fg = c.line_nr },
    SignColumn = { bg = bg },
    VertSplit = { fg = c.fg0 },
    WinSeparator = { fg = c.fg0 },
    Visual = { bg = bg_visual },
    VisualNOS = { bg = bg_visual },
    Pmenu = { fg = c.green_muted, bg = bg_float },
    PmenuSel = { fg = c.green_muted, bg = bg_highlight },
    PmenuSbar = { bg = bg_float },
    PmenuThumb = { bg = c.fg0 },
    Search = { fg = c.green, bg = bg_visual, bold = true },
    IncSearch = { fg = c.green, bg = bg_visual, bold = true },
    CurSearch = { fg = c.bg1, bg = c.green },
    MatchParen = { fg = c.purple, bold = true },
    Directory = { fg = c.teal_dark },
    NonText = { fg = c.fg0 },
    Conceal = { fg = c.fg0 },
    SpecialKey = { fg = c.fg0 },
    Whitespace = { fg = c.bg3 },
    EndOfBuffer = { fg = c.bg1 },
    Added = { fg = c.green_muted },
    Removed = { fg = c.purple },
    Changed = { fg = c.yellow },

    Comment = style({ fg = c.dark_muted }, s.comments),
    Constant = { fg = c.amber },
    String = { fg = c.green_light },
    Character = { fg = c.green_light },
    Number = { fg = c.amber },
    Boolean = { fg = c.yellow_muted, bold = true },
    Float = { fg = c.amber },
    Identifier = style({ fg = c.teal }, s.variables),
    Function = style({ fg = c.teal_dark }, s.functions),
    Statement = style({ fg = c.fg0 }, s.keywords),
    Conditional = style({ fg = c.fg0 }, s.keywords),
    Repeat = style({ fg = c.fg0 }, s.keywords),
    Label = style({ fg = c.fg0 }, s.keywords),
    Operator = { fg = c.green_dark },
    Keyword = style({ fg = c.fg0 }, s.keywords),
    Exception = style({ fg = c.fg0 }, s.keywords),
    PreProc = { fg = "#3F5242", bold = true },
    Include = { fg = "#678C61" },
    Define = { fg = "#6FC084" },
    Macro = { fg = "#507350", bold = true },
    PreCondit = { fg = "#4F7E7E" },
    Type = { fg = c.fg1, bold = true },
    StorageClass = { fg = c.purple },
    Structure = { fg = "#437F7F", bold = true },
    Typedef = { fg = c.green },
    Special = { fg = "#477340", bold = true },
    SpecialChar = { fg = c.fg0 },
    Tag = { fg = c.green },
    Delimiter = { fg = "#4D4000" },
    SpecialComment = { fg = c.fg0 },
    Debug = { fg = c.green },
    Underlined = { fg = "#348B4A", underline = true },
    Error = { fg = "#C1FF8A" },
    Todo = { fg = c.yellow_bright, bold = true },
    Title = { fg = c.yellow_muted, bold = true },

    ["@variable"] = style({ fg = c.green_light }, s.variables),
    ["@variable.builtin"] = style({ fg = c.green_muted }, s.variables),
    ["@constant"] = { fg = c.amber },
    ["@constant.builtin"] = { fg = c.amber },
    ["@constant.macro"] = { fg = c.amber },
    ["@boolean"] = { fg = c.yellow_muted, bold = true },
    ["@number"] = { fg = c.amber },
    ["@float"] = { fg = c.amber },
    ["@function"] = style({ fg = c.teal_dark }, s.functions),
    ["@function.builtin"] = style({ fg = "#204C18" }, s.functions),
    ["@function.macro"] = style({ fg = "#204C18" }, s.functions),
    ["@method"] = style({ fg = "#2BB170" }, s.functions),
    ["@parameter"] = { fg = c.green_muted },
    ["@field"] = { fg = c.green_dark },
    ["@property"] = { fg = c.green_dark },
    ["@string"] = { fg = c.green_light },
    ["@constructor"] = { fg = c.purple },
    ["@type.builtin"] = { fg = "#204C18", bold = true },
    ["@keyword"] = style({ fg = c.fg0 }, s.keywords),
    ["@keyword.return"] = style({ fg = c.fg0 }, s.keywords),
    ["@keyword.operator"] = style({ fg = c.fg0 }, s.keywords),
    ["@keyword.function"] = style({ fg = c.fg0 }, s.keywords),
    ["@keyword.conditional"] = style({ fg = c.fg0 }, s.keywords),
    ["@keyword.repeat"] = style({ fg = c.fg0 }, s.keywords),
    ["@punctuation.delimiter"] = { fg = "#009850" },
    ["@punctuation.bracket"] = { fg = "#556556" },
    ["@punctuation.special"] = { fg = c.purple },
    ["@string.escape"] = { fg = c.purple },
    ["@string.regex"] = { fg = c.purple },
    ["@text"] = { fg = "#64BB43" },
    ["@text.strong"] = { fg = c.green_light, bold = true },
    ["@text.emphasis"] = { fg = c.green_light, italic = true },
    ["@text.underline"] = { fg = "#348B4A", underline = true },
    ["@text.title"] = { fg = c.yellow_muted, bold = true },
    ["@text.uri"] = { fg = c.blue, underline = true },
    ["@namespace"] = { fg = "#204C18" },
    ["@tag"] = { fg = c.yellow_muted },
    ["@tag.attribute"] = { fg = c.green_muted },
    ["@tag.delimiter"] = { fg = c.green_dark },
    ["@label.json"] = { fg = c.dark_muted },
    ["@property.json"] = { fg = c.dark_muted },
    ["@string.json"] = { fg = c.green_light },
    ["@number.json"] = { fg = c.amber },
    ["@boolean.json"] = { fg = c.yellow_muted, bold = true },
    ["@field.yaml"] = { fg = c.yellow_muted },
    ["@property.yaml"] = { fg = c.yellow_muted },
    ["@label.yaml"] = { fg = c.yellow_muted },
    ["@tag.yaml"] = { fg = c.yellow_muted },
    ["@string.yaml"] = { fg = c.amber },
    ["@string.special.yaml"] = { fg = c.amber },
    ["@number.yaml"] = { fg = c.amber },
    ["@boolean.yaml"] = { fg = c.yellow_muted, bold = true },
    ["@constant.yaml"] = { fg = c.amber },
    ["@property.toml"] = { fg = "#806040" },
    ["@type.toml"] = { fg = c.yellow_muted, bold = true },
    ["@string.toml"] = { fg = c.amber },
    ["@number.toml"] = { fg = c.amber },
    ["@boolean.toml"] = { fg = c.yellow_muted, bold = true },
    ["@property.css"] = { fg = "#3a2a4a" },
    ["@type.css"] = { fg = c.yellow_muted },
    ["@tag.css"] = { fg = c.yellow_muted },
    ["@string.css"] = { fg = "#7a5a9a" },
    ["@number.css"] = { fg = c.amber },
    ["@constant.css"] = { fg = "#7a5a9a" },
    ["@property.ini"] = { fg = "#2a4a6a" },
    ["@label.ini"] = { fg = c.yellow_muted, bold = true },
    ["@type.ini"] = { fg = c.yellow_muted, bold = true },
    ["@string.ini"] = { fg = c.blue },
    ["@number.ini"] = { fg = c.amber },
    ["@markup.heading"] = { fg = c.yellow_muted, bold = true },
    ["@markup.heading.1"] = { fg = c.yellow_muted, bold = true },
    ["@markup.heading.2"] = { fg = c.yellow_muted, bold = true },
    ["@markup.heading.3"] = { fg = c.yellow_muted },
    ["@markup.heading.4"] = { fg = c.yellow_muted },
    ["@markup.strong"] = { fg = c.green_light, bold = true },
    ["@markup.italic"] = { fg = c.green_muted, italic = true },
    ["@markup.link"] = { fg = c.teal, underline = true },
    ["@markup.link.label"] = { fg = c.teal_dark },
    ["@markup.link.url"] = { fg = c.blue, underline = true },
    ["@markup.raw"] = { fg = c.green_dark },
    ["@markup.list"] = { fg = c.green_muted },
    ["@markup.quote"] = { fg = c.fg0, italic = true },

    DiagnosticError = { fg = "#C1FF8A" },
    DiagnosticWarn = { fg = c.yellow },
    DiagnosticInfo = { fg = c.blue },
    DiagnosticHint = { fg = c.teal },

    DiffAdd = { fg = c.green_muted },
    DiffChange = { fg = c.yellow },
    DiffDelete = { fg = c.purple },
    DiffText = { fg = c.green },
    GitSignsAdd = { fg = c.green_muted },
    GitSignsChange = { fg = c.yellow },
    GitSignsDelete = { fg = c.purple },

    SnacksPickerNormal = { fg = c.fg1, bg = bg_snacks },
    SnacksPickerBorder = { fg = c.fg0, bg = bg_snacks },
    SnacksPickerTitle = { fg = c.green, bg = bg_snacks, bold = true },
    SnacksPickerPrompt = { fg = c.green, bg = bg_snacks },
    SnacksPickerMatch = { fg = c.green, bold = true },
    SnacksPickerSelected = { fg = c.fg1, bg = bg_highlight, bold = true },
    SnacksPickerDir = { fg = c.fg0 },
    SnacksPickerDirectory = { fg = c.teal_dark },
    SnacksPickerFile = { fg = c.fg1 },
    SnacksPickerIcon = { fg = c.green_muted },
    SnacksPickerIconDirectory = { fg = c.teal_dark },
    SnacksPickerRow = { fg = c.fg1 },
    SnacksPickerComment = { fg = c.fg0, italic = true },
    SnacksPickerIdx = { fg = c.fg0 },
    SnacksPickerPreview = { bg = bg },
    SnacksPickerCursorLine = { bg = bg_highlight },
    SnacksPickerList = { fg = c.fg1, bg = bg_snacks },
    SnacksPickerListBorder = { fg = c.fg0, bg = bg_snacks },
    SnacksPickerListCursorLine = { bg = bg_highlight },
    SnacksPickerListTitle = { fg = c.green, bg = bg_snacks, bold = true },
    SnacksPickerListFooter = { fg = c.fg0, bg = bg_snacks },
    SnacksPickerSpecial = { fg = c.green },
    SnacksPickerLabel = { fg = c.green },
    SnacksPickerTotals = { fg = c.fg0 },
    SnacksPickerPathIgnored = { fg = c.fg0 },
    SnacksPickerPathHidden = { fg = c.fg0 },
    SnacksPickerDimmed = { fg = c.fg0 },
    SnacksPickerTree = { fg = c.fg0 },
    SnacksPickerGitBranch = { fg = c.green },
    SnacksPickerGitBranchCurrent = { fg = c.green, bold = true },
    SnacksPickerGitCommit = { fg = c.purple },
    SnacksPickerGitDate = { fg = c.fg0 },
    SnacksPickerGitAuthor = { fg = c.amber },
    SnacksPickerGitStatus = { fg = c.green },
    SnacksInputNormal = { fg = c.fg1, bg = bg_snacks },
    SnacksInputBorder = { fg = c.fg0, bg = bg_snacks },
    SnacksInputTitle = { fg = c.green, bold = true },
    SnacksNotifierNormal = { fg = c.fg1, bg = bg_snacks },
    SnacksNotifierBorder = { fg = c.fg0 },
    SnacksNotifierInfo = { fg = c.green_muted },
    SnacksNotifierWarn = { fg = c.yellow },
    SnacksNotifierError = { fg = c.green_light },
    SnacksNotifierDebug = { fg = c.fg0 },
    SnacksNotifierTrace = { fg = c.purple },
    SnacksDashboardNormal = { fg = c.fg1, bg = bg },
    SnacksDashboardHeader = { fg = c.green },
    SnacksDashboardFooter = { fg = c.fg0 },
    SnacksDashboardIcon = { fg = c.green_muted },
    SnacksDashboardKey = { fg = c.green },
    SnacksDashboardDesc = { fg = c.fg1 },
    SnacksDashboardDir = { fg = c.fg0 },
    SnacksDashboardFile = { fg = c.fg1 },
    SnacksDashboardSpecial = { fg = c.yellow_muted },
    SnacksDashboardTerminal = { fg = c.fg1 },
    SnacksGitAdd = { fg = c.green_muted },
    SnacksGitChange = { fg = c.yellow },
    SnacksGitDelete = { fg = c.purple },
    SnacksPickerGitStatusAdded = { fg = c.green_muted },
    SnacksPickerGitStatusModified = { fg = c.yellow },
    SnacksPickerGitStatusDeleted = { fg = c.purple },
    SnacksPickerGitStatusUntracked = { fg = c.teal },
    SnacksPickerGitStatusIgnored = { fg = c.fg0 },
    SnacksPickerGitStatusRenamed = { fg = c.yellow },
    SnacksPickerGitStatusCopied = { fg = c.green_muted },
    SnacksPickerGitStatusUnmerged = { fg = c.purple },
    SnacksPickerGitStatusStaged = { fg = c.green_muted },
    SnacksIndent = { fg = c.bg3 },
    SnacksIndentScope = { fg = c.green_muted },
    SnacksIndentChunk = { fg = c.green_muted },
    SnacksWordsCurrentLine = { bg = bg_highlight },
    SnacksWordsCursor = { bg = bg_highlight, bold = true },
    SnacksWordsUnderline = { underline = true },
    SnacksZen = { bg = bg },
    SnacksWinNormal = { fg = c.fg1, bg = bg_snacks },
    SnacksWinBorder = { fg = c.fg0, bg = bg_snacks },
    SnacksStatuscolumnMark = { fg = c.green },
    SnacksStatuscolumnFold = { fg = c.fg0 },
    SnacksDebugPrint = { fg = c.green },
    SnacksRename = { fg = c.green, bold = true },
    SnacksRenameMatch = { fg = c.green, underline = true },
    SnacksDim = { fg = c.fg0 },
    SnacksScratch = { fg = c.fg1, bg = bg_snacks },
    SnacksScratchKey = { fg = c.green },
    SnacksScratchDesc = { fg = c.fg1 },
    SnacksProfilerIconInfo = { fg = c.blue },
    SnacksProfilerBadge = { fg = c.bg1, bg = c.green },
    SnacksTerminal = { fg = c.fg1, bg = bg },
    SnacksTerminalBorder = { fg = c.fg0, bg = bg },
    SnacksTerminalTitle = { fg = c.green, bold = true },
    SnacksLazygit = { fg = c.fg1, bg = bg },
    SnacksLazygitBorder = { fg = c.fg0, bg = bg },

    TelescopeNormal = { fg = c.fg1, bg = bg_float },
    TelescopeBorder = { fg = c.fg0, bg = bg_float },
    TelescopeTitle = { fg = c.green, bold = true },
    TelescopePromptNormal = { fg = c.fg2, bg = bg_float },
    TelescopePromptBorder = { fg = c.fg0, bg = bg_float },
    TelescopePromptTitle = { fg = c.green, bold = true },
    TelescopeResultsNormal = { fg = c.fg1, bg = bg_float },
    TelescopeResultsBorder = { fg = c.fg0, bg = bg_float },
    TelescopePreviewNormal = { fg = c.fg1, bg = bg },
    TelescopePreviewBorder = { fg = c.fg0, bg = bg },
    TelescopeSelection = { fg = c.fg2, bg = bg_highlight },
    TelescopeSelectionCaret = { fg = c.green },
    TelescopeMatching = { fg = c.green, bold = true },

    NvimTreeNormal = { fg = c.fg1, bg = bg },
    NvimTreeFolderName = { fg = c.fg1 },
    NvimTreeFolderIcon = { fg = c.green_muted },
    NvimTreeOpenedFolderName = { fg = c.green },
    NvimTreeRootFolder = { fg = c.green, bold = true },
    NvimTreeSpecialFile = { fg = c.yellow_muted },
    NvimTreeGitDirty = { fg = c.yellow },
    NvimTreeGitNew = { fg = c.green_muted },
    NvimTreeGitDeleted = { fg = c.purple },
    NvimTreeIndentMarker = { fg = c.fg0 },

    NERDTreeDir = { fg = c.fg1 },
    NERDTreeDirSlash = { fg = c.fg0 },
    NERDTreeOpenable = { fg = c.green_muted },
    NERDTreeClosable = { fg = c.green_muted },
    NERDTreeFile = { fg = c.fg1 },
    NERDTreeExecFile = { fg = c.green },
    NERDTreeUp = { fg = c.fg0 },
    NERDTreeCWD = { fg = c.green, bold = true },

    SagaNormal = { fg = c.fg1, bg = bg_float },
    SagaBorder = { fg = c.fg0 },
    SagaTitle = { fg = c.green, bold = true },
    SagaExpand = { fg = c.green_muted },
    SagaCollapse = { fg = c.green_muted },
    SagaCount = { fg = c.purple },
    SagaBeacon = { bg = c.green_muted },
    ActionPreviewNormal = { fg = c.fg1, bg = bg_float },
    ActionPreviewBorder = { fg = c.fg0, bg = bg_float },
    ActionPreviewTitle = { fg = c.green, bold = true },
    CodeActionNormal = { fg = c.fg1, bg = bg_float },
    CodeActionBorder = { fg = c.fg0 },
    CodeActionText = { fg = c.fg1 },
    CodeActionNumber = { fg = c.green },
    FinderNormal = { fg = c.fg1, bg = bg_float },
    FinderBorder = { fg = c.fg0, bg = bg_float },
    FinderPreviewSearch = { fg = c.green, bold = true },
    FinderFileName = { fg = c.fg1 },
    FinderIcon = { fg = c.green_muted },
    FinderCount = { fg = c.purple },
    FinderType = { fg = c.teal },
    RenameNormal = { fg = c.fg1, bg = bg_float },
    RenameBorder = { fg = c.fg0 },
    HoverNormal = { fg = c.fg1, bg = bg_float },
    HoverBorder = { fg = c.fg0 },
    DefinitionNormal = { fg = c.fg1, bg = bg_float },
    DefinitionBorder = { fg = c.fg0 },
    TerminalNormal = { fg = c.fg1, bg = bg },
    TerminalBorder = { fg = c.fg0 },
    DiagnosticBorder = { fg = c.fg0 },
    DiagnosticNormal = { fg = c.fg1, bg = bg_float },
    DiagnosticSource = { fg = c.fg0 },
    DiagnosticPos = { fg = c.fg0 },
    CallHierarchyNormal = { fg = c.fg1, bg = bg_float },
    CallHierarchyBorder = { fg = c.fg0 },
    LspSagaLightBulb = { fg = c.yellow },

    TroubleNormal = { fg = c.fg1, bg = bg },
    TroubleCount = { fg = c.purple, bg = bg_highlight },
    TroubleError = { fg = "#C1FF8A" },
    TroubleWarning = { fg = c.yellow },
    TroubleInformation = { fg = c.blue },
    TroubleHint = { fg = c.teal },
    TroubleSignError = { fg = "#C1FF8A" },
    TroubleSignWarning = { fg = c.yellow },
    TroubleSignInformation = { fg = c.blue },
    TroubleSignHint = { fg = c.teal },
    TroubleFile = { fg = c.fg1 },
    TroubleFoldIcon = { fg = c.green_muted },
    TroubleLocation = { fg = c.fg0 },
    TroubleIndent = { fg = c.fg0 },
    TroubleCode = { fg = c.fg0 },
    TroubleSource = { fg = c.fg0 },
    TroubleText = { fg = c.fg1 },

    GitGutterAdd = { fg = c.green_muted },
    GitGutterChange = { fg = c.yellow },
    GitGutterDelete = { fg = c.purple },
    GitGutterChangeDelete = { fg = c.purple },

    gitmessengerPopupNormal = { fg = c.fg1, bg = bg_float },
    gitmessengerHeader = { fg = c.green },
    gitmessengerHash = { fg = c.purple },
    gitmessengerHistory = { fg = c.fg0 },

    WhichKey = { fg = c.green },
    WhichKeyGroup = { fg = c.teal },
    WhichKeySeparator = { fg = c.fg0 },
    WhichKeyDesc = { fg = c.fg1 },
    WhichKeyFloat = { bg = bg_float },
    WhichKeyBorder = { fg = c.fg0 },
    WhichKeyValue = { fg = c.fg0 },

    IndentBlanklineChar = { fg = c.bg3 },
    IndentBlanklineContextChar = { fg = c.green_muted },
    IndentBlanklineContextStart = { sp = c.green_muted, underline = true },
    IndentBlanklineSpaceChar = { fg = c.bg3 },
    IblIndent = { fg = c.bg3 },
    IblScope = { fg = c.green_muted },

    DashboardHeader = { fg = c.green },
    DashboardFooter = { fg = c.fg0 },
    DashboardCenter = { fg = c.fg1 },
    DashboardShortCut = { fg = c.green },
    DashboardIcon = { fg = c.green_muted },
    DashboardKey = { fg = c.green },
    DashboardDesc = { fg = c.fg1 },

    BufferLineFill = { bg = c.bg0 },
    BufferLineBackground = { fg = c.fg0, bg = c.bg0 },
    BufferLineBufferVisible = { fg = c.fg1, bg = c.bg0 },
    BufferLineBufferSelected = { fg = c.fg2, bg = bg, bold = true },
    BufferLineTab = { fg = c.fg0, bg = c.bg0 },
    BufferLineTabSelected = { fg = c.green, bg = bg },
    BufferLineTabClose = { fg = c.fg0, bg = c.bg0 },
    BufferLineIndicatorSelected = { fg = c.green, bg = bg },
    BufferLineSeparator = { fg = c.bg0, bg = c.bg0 },
    BufferLineSeparatorVisible = { fg = c.bg0, bg = c.bg0 },
    BufferLineSeparatorSelected = { fg = c.bg0, bg = bg },
    BufferLineModified = { fg = c.yellow },
    BufferLineModifiedVisible = { fg = c.yellow },
    BufferLineModifiedSelected = { fg = c.yellow },
    BufferLineError = { fg = "#C1FF8A" },
    BufferLineWarning = { fg = c.yellow },
    BufferLineInfo = { fg = c.blue },
    BufferLineHint = { fg = c.teal },

    StatusLine = { fg = c.fg1, bg = c.bg0 },
    StatusLineNC = { fg = c.fg0, bg = c.bg0 },

    NeogitBranch = { fg = c.green },
    NeogitRemote = { fg = c.teal },
    NeogitHunkHeader = { fg = c.fg1, bg = bg_highlight },
    NeogitHunkHeaderHighlight = { fg = c.fg2, bg = bg_visual },
    NeogitDiffContext = { fg = c.fg0, bg = bg },
    NeogitDiffContextHighlight = { fg = c.fg1, bg = bg_highlight },
    NeogitDiffAdd = { fg = c.green_muted, bg = bg },
    NeogitDiffAddHighlight = { fg = c.green_muted, bg = bg_highlight },
    NeogitDiffDelete = { fg = c.purple, bg = bg },
    NeogitDiffDeleteHighlight = { fg = c.purple, bg = bg_highlight },
    NeogitNotificationInfo = { fg = c.blue },
    NeogitNotificationWarning = { fg = c.yellow },
    NeogitNotificationError = { fg = "#C1FF8A" },

    Sneak = { fg = c.bg1, bg = c.green },
    SneakScope = { bg = bg_visual },

    LightspeedLabel = { fg = c.green, bold = true, underline = true },
    LightspeedLabelOverlapped = { fg = c.teal, bold = true, underline = true },
    LightspeedLabelDistant = { fg = c.yellow, bold = true, underline = true },
    LightspeedShortcut = { fg = c.bg1, bg = c.green, bold = true },
    LightspeedMaskedChar = { fg = c.fg0 },
    LightspeedUnlabeledMatch = { fg = c.fg2, bold = true },
    LightspeedPendingOpArea = { bg = c.green_muted },
    LightspeedGreyWash = { fg = c.fg0 },

    LeapMatch = { fg = c.fg2, bold = true },
    LeapLabelPrimary = { fg = c.bg1, bg = c.green, bold = true },
    LeapLabelSecondary = { fg = c.bg1, bg = c.teal, bold = true },
    LeapBackdrop = { fg = c.fg0 },

    BufferCurrent = { fg = c.fg2, bg = bg, bold = true },
    BufferCurrentIndex = { fg = c.green, bg = bg },
    BufferCurrentMod = { fg = c.yellow, bg = bg },
    BufferCurrentSign = { fg = c.green, bg = bg },
    BufferCurrentTarget = { fg = c.green, bg = bg, bold = true },
    BufferVisible = { fg = c.fg1, bg = c.bg0 },
    BufferVisibleIndex = { fg = c.fg0, bg = c.bg0 },
    BufferVisibleMod = { fg = c.yellow, bg = c.bg0 },
    BufferVisibleSign = { fg = c.fg0, bg = c.bg0 },
    BufferVisibleTarget = { fg = c.green, bg = c.bg0 },
    BufferInactive = { fg = c.fg0, bg = c.bg0 },
    BufferInactiveIndex = { fg = c.fg0, bg = c.bg0 },
    BufferInactiveMod = { fg = c.yellow, bg = c.bg0 },
    BufferInactiveSign = { fg = c.fg0, bg = c.bg0 },
    BufferInactiveTarget = { fg = c.green, bg = c.bg0 },
    BufferTabpages = { fg = c.green, bg = c.bg0, bold = true },
    BufferTabpageFill = { bg = c.bg0 },

    NotifyERRORBorder = { fg = "#C1FF8A" },
    NotifyWARNBorder = { fg = c.yellow },
    NotifyINFOBorder = { fg = c.blue },
    NotifyDEBUGBorder = { fg = c.fg0 },
    NotifyTRACEBorder = { fg = c.purple },
    NotifyERRORIcon = { fg = "#C1FF8A" },
    NotifyWARNIcon = { fg = c.yellow },
    NotifyINFOIcon = { fg = c.blue },
    NotifyDEBUGIcon = { fg = c.fg0 },
    NotifyTRACEIcon = { fg = c.purple },
    NotifyERRORTitle = { fg = "#C1FF8A" },
    NotifyWARNTitle = { fg = c.yellow },
    NotifyINFOTitle = { fg = c.blue },
    NotifyDEBUGTitle = { fg = c.fg0 },
    NotifyTRACETitle = { fg = c.purple },
    NotifyERRORBody = { fg = c.fg1, bg = bg_float },
    NotifyWARNBody = { fg = c.fg1, bg = bg_float },
    NotifyINFOBody = { fg = c.fg1, bg = bg_float },
    NotifyDEBUGBody = { fg = c.fg1, bg = bg_float },
    NotifyTRACEBody = { fg = c.fg1, bg = bg_float },

    MiniCompletionActiveParameter = { underline = true },
    MiniCursorword = { bg = bg_highlight },
    MiniCursorwordCurrent = { bg = bg_highlight },
    MiniIndentscopeSymbol = { fg = c.green_muted },
    MiniIndentscopePrefix = { nocombine = true },
    MiniJump = { fg = c.bg1, bg = c.green },
    MiniJump2dSpot = { fg = c.green, bold = true },
    MiniStarterCurrent = { nocombine = true },
    MiniStarterFooter = { fg = c.fg0, italic = true },
    MiniStarterHeader = { fg = c.green },
    MiniStarterInactive = { fg = c.fg0 },
    MiniStarterItem = { fg = c.fg1 },
    MiniStarterItemBullet = { fg = c.green_muted },
    MiniStarterItemPrefix = { fg = c.yellow },
    MiniStarterSection = { fg = c.green },
    MiniStarterQuery = { fg = c.green },
    MiniStatuslineDevinfo = { fg = c.fg1, bg = bg_highlight },
    MiniStatuslineFileinfo = { fg = c.fg1, bg = bg_highlight },
    MiniStatuslineFilename = { fg = c.fg0, bg = c.bg0 },
    MiniStatuslineInactive = { fg = c.fg0, bg = c.bg0 },
    MiniStatuslineModeCommand = { fg = c.bg1, bg = c.yellow, bold = true },
    MiniStatuslineModeInsert = { fg = c.bg1, bg = c.green, bold = true },
    MiniStatuslineModeNormal = { fg = c.bg1, bg = c.teal, bold = true },
    MiniStatuslineModeOther = { fg = c.bg1, bg = c.purple, bold = true },
    MiniStatuslineModeReplace = { fg = c.bg1, bg = c.amber, bold = true },
    MiniStatuslineModeVisual = { fg = c.bg1, bg = c.green_muted, bold = true },
    MiniSurround = { fg = c.bg1, bg = c.green },
    MiniTablineCurrent = { fg = c.fg2, bg = bg, bold = true },
    MiniTablineFill = { bg = c.bg0 },
    MiniTablineHidden = { fg = c.fg0, bg = c.bg0 },
    MiniTablineModifiedCurrent = { fg = c.yellow, bg = bg, bold = true },
    MiniTablineModifiedHidden = { fg = c.yellow, bg = c.bg0 },
    MiniTablineModifiedVisible = { fg = c.yellow, bg = c.bg0 },
    MiniTablineTabpagesection = { fg = c.green, bg = c.bg0 },
    MiniTablineVisible = { fg = c.fg1, bg = c.bg0 },
    MiniTestEmphasis = { bold = true },
    MiniTestFail = { fg = "#C1FF8A", bold = true },
    MiniTestPass = { fg = c.green, bold = true },
    MiniTrailspace = { bg = c.purple },

    AerialLine = { bg = bg_highlight },
    AerialGuide = { fg = c.fg0 },
    AerialClass = { fg = c.teal },
    AerialClassIcon = { fg = c.teal },
    AerialFunction = { fg = c.teal_dark },
    AerialFunctionIcon = { fg = c.teal_dark },
    AerialMethod = { fg = c.teal_dark },
    AerialMethodIcon = { fg = c.teal_dark },
    AerialStruct = { fg = c.purple },
    AerialStructIcon = { fg = c.purple },
    AerialField = { fg = c.green_dark },
    AerialFieldIcon = { fg = c.green_dark },
    AerialConstructor = { fg = c.purple },
    AerialConstructorIcon = { fg = c.purple },
    AerialEnum = { fg = c.yellow_muted },
    AerialEnumIcon = { fg = c.yellow_muted },
    AerialInterface = { fg = c.teal },
    AerialInterfaceIcon = { fg = c.teal },
    AerialModule = { fg = c.green_muted },
    AerialModuleIcon = { fg = c.green_muted },
    AerialNamespace = { fg = c.green_muted },
    AerialNamespaceIcon = { fg = c.green_muted },
    AerialProperty = { fg = c.green_dark },
    AerialPropertyIcon = { fg = c.green_dark },
    AerialVariable = { fg = c.green_light },
    AerialVariableIcon = { fg = c.green_light },
    AerialConstant = { fg = c.amber },
    AerialConstantIcon = { fg = c.amber },
    AerialString = { fg = c.green_light },
    AerialStringIcon = { fg = c.green_light },
    AerialNumber = { fg = c.amber },
    AerialNumberIcon = { fg = c.amber },
    AerialBoolean = { fg = c.yellow_muted },
    AerialBooleanIcon = { fg = c.yellow_muted },
    AerialArray = { fg = c.fg1 },
    AerialArrayIcon = { fg = c.fg1 },
    AerialObject = { fg = c.fg1 },
    AerialObjectIcon = { fg = c.fg1 },
    AerialKey = { fg = c.teal },
    AerialKeyIcon = { fg = c.teal },
    AerialNull = { fg = c.fg0 },
    AerialNullIcon = { fg = c.fg0 },

    Headline1 = { fg = c.yellow_muted, bg = c.bg2, bold = true },
    Headline2 = { fg = c.green, bg = c.bg2, bold = true },
    Headline3 = { fg = c.teal, bg = c.bg2 },
    Headline4 = { fg = c.blue, bg = c.bg2 },
    Headline5 = { fg = c.purple, bg = c.bg2 },
    Headline6 = { fg = c.fg1, bg = c.bg2 },
    CodeBlock = { bg = c.bg0 },
    Dash = { fg = c.fg0 },
    Quote = { fg = c.fg0, italic = true },
  }

  for group, opts in pairs(cfg.highlights) do
    hl[group] = vim.tbl_extend("force", hl[group] or {}, opts)
  end

  return hl
end

local function set_terminal_colors()
  local c = M.colors
  vim.g.terminal_color_0 = c.bg1
  vim.g.terminal_color_1 = c.purple
  vim.g.terminal_color_2 = c.green_muted
  vim.g.terminal_color_3 = c.yellow
  vim.g.terminal_color_4 = c.blue
  vim.g.terminal_color_5 = c.purple
  vim.g.terminal_color_6 = c.teal
  vim.g.terminal_color_7 = c.fg1
  vim.g.terminal_color_8 = c.fg0
  vim.g.terminal_color_9 = c.purple
  vim.g.terminal_color_10 = c.green
  vim.g.terminal_color_11 = c.yellow_bright
  vim.g.terminal_color_12 = c.blue
  vim.g.terminal_color_13 = c.purple
  vim.g.terminal_color_14 = c.teal_dark
  vim.g.terminal_color_15 = c.fg2
end

function M.load()
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "retro-fallout"

  local highlights = get_highlights()
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end

  if M.config.terminal_colors then
    set_terminal_colors()
  end
end

return M
