-- Retro Fallout - A Pip-Boy inspired theme
-- Based on darkmatrix by i3d

local M = {}

M.colors = {
  -- Backgrounds
  bg0 = "#050804",      -- darkest (dim inactive)
  bg1 = "#0A0F09",      -- normal background
  bg2 = "#0F1A0D",      -- highlight
  bg3 = "#1A2A1A",      -- visual/selection

  -- Foregrounds
  fg0 = "#4e8e4f",      -- dim/muted
  fg1 = "#8ACC8A",      -- normal
  fg2 = "#95FF80",      -- bright

  -- Greens (Pip-Boy palette)
  green = "#95FF80",
  green_light = "#7BCF6B",
  green_muted = "#003b10",
  green_dark = "#1e3721",

  -- Accent colors
  teal = "#249a68",
  teal_dark = "#00B25E",
  purple = "#513C67",
  blue = "#4692EA",

  -- Warm accents
  amber = "#a08060",
  yellow = "#B0B400",
  yellow_bright = "#FAFF00",
  yellow_muted = "#d7d7af",

  -- UI colors
  dark_muted = "#487041",
  line_nr = "#62A058",
  cursor_line = "#152515",
}

local default_config = {
  transparent = false,
  dim_inactive = false,
}

M.config = vim.deepcopy(default_config)

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", vim.deepcopy(default_config), opts or {})
end

local function get_highlights()
  local c = M.colors
  local cfg = M.config

  local trans = cfg.transparent
  local dim = cfg.dim_inactive

  -- Resolve backgrounds based on config
  local bg = trans and "NONE" or c.bg1
  local bg_nc = dim and c.bg0 or bg
  local bg_float = c.bg0
  local bg_highlight = c.bg2
  local bg_visual = c.bg3

  return {
    -- UI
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

    -- Syntax
    Comment = { fg = c.dark_muted, italic = true },

    Constant = { fg = c.amber },
    String = { fg = c.green_light },
    Character = { fg = c.green_light },
    Number = { fg = c.amber },
    Boolean = { fg = c.yellow_muted, bold = true },
    Float = { fg = c.amber },

    Identifier = { fg = c.teal, bold = true },
    Function = { fg = c.teal_dark, bold = true },

    Statement = { fg = c.fg0 },
    Conditional = { fg = c.fg0 },
    Repeat = { fg = c.fg0 },
    Label = { fg = c.fg0 },
    Operator = { fg = c.green_dark },
    Keyword = { fg = c.fg0 },
    Exception = { fg = c.fg0 },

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

    -- Treesitter
    ["@variable"] = { fg = c.green_light },
    ["@variable.builtin"] = { fg = c.green_muted },
    ["@constant"] = { fg = c.amber },
    ["@constant.builtin"] = { fg = c.amber },
    ["@constant.macro"] = { fg = c.amber },
    ["@boolean"] = { fg = c.yellow_muted, bold = true },
    ["@number"] = { fg = c.amber },
    ["@float"] = { fg = c.amber },

    ["@function"] = { fg = c.teal_dark, bold = true },
    ["@function.builtin"] = { fg = "#204C18", bold = true },
    ["@function.macro"] = { fg = "#204C18", bold = true },
    ["@method"] = { fg = "#2BB170" },

    ["@parameter"] = { fg = c.green_muted },
    ["@field"] = { fg = c.green_dark },
    ["@property"] = { fg = c.green_dark },
    ["@string"] = { fg = c.green_light },

    ["@constructor"] = { fg = c.purple },
    ["@type.builtin"] = { fg = "#204C18", bold = true },

    ["@keyword"] = { fg = c.fg0 },
    ["@keyword.return"] = { fg = c.fg0 },
    ["@keyword.operator"] = { fg = c.fg0 },
    ["@keyword.function"] = { fg = c.fg0 },
    ["@keyword.conditional"] = { fg = c.fg0 },
    ["@keyword.repeat"] = { fg = c.fg0 },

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

    -- Tags (HTML/XML) - yellow like titles
    ["@tag"] = { fg = c.yellow_muted },
    ["@tag.attribute"] = { fg = c.green_muted },
    ["@tag.delimiter"] = { fg = c.green_dark },

    -- JSON - muted keys, green values
    ["@label.json"] = { fg = c.dark_muted },
    ["@property.json"] = { fg = c.dark_muted },
    ["@string.json"] = { fg = c.green_light },
    ["@number.json"] = { fg = c.amber },
    ["@boolean.json"] = { fg = c.yellow_muted, bold = true },

    -- YAML - yellowish titles, amber values
    ["@field.yaml"] = { fg = c.yellow_muted },
    ["@property.yaml"] = { fg = c.yellow_muted },
    ["@label.yaml"] = { fg = c.yellow_muted },
    ["@tag.yaml"] = { fg = c.yellow_muted },
    ["@string.yaml"] = { fg = c.amber },
    ["@string.special.yaml"] = { fg = c.amber },
    ["@number.yaml"] = { fg = c.amber },
    ["@boolean.yaml"] = { fg = c.yellow_muted, bold = true },
    ["@constant.yaml"] = { fg = c.amber },

    -- TOML (amber/brown hue) - keys muted, values bright, tables yellow
    ["@property.toml"] = { fg = "#806040" },
    ["@type.toml"] = { fg = c.yellow_muted, bold = true },
    ["@string.toml"] = { fg = c.amber },
    ["@number.toml"] = { fg = c.amber },
    ["@boolean.toml"] = { fg = c.yellow_muted, bold = true },

    -- CSS (purple hue) - properties muted, values bright, selectors yellow
    ["@property.css"] = { fg = "#3a2a4a" },
    ["@type.css"] = { fg = c.yellow_muted },
    ["@tag.css"] = { fg = c.yellow_muted },
    ["@string.css"] = { fg = "#7a5a9a" },
    ["@number.css"] = { fg = c.amber },
    ["@constant.css"] = { fg = "#7a5a9a" },

    -- INI/conf (blue hue) - keys muted, values bright, sections yellow
    ["@property.ini"] = { fg = "#2a4a6a" },
    ["@label.ini"] = { fg = c.yellow_muted, bold = true },
    ["@type.ini"] = { fg = c.yellow_muted, bold = true },
    ["@string.ini"] = { fg = c.blue },
    ["@number.ini"] = { fg = c.amber },

    -- Markdown - headers yellow, rest green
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

    -- LSP
    DiagnosticError = { fg = "#C1FF8A" },
    DiagnosticWarn = { fg = c.yellow },
    DiagnosticInfo = { fg = c.blue },
    DiagnosticHint = { fg = c.teal },

    -- Git
    DiffAdd = { fg = c.green_muted },
    DiffChange = { fg = c.yellow },
    DiffDelete = { fg = c.purple },
    DiffText = { fg = c.green },

    GitSignsAdd = { fg = c.green_muted },
    GitSignsChange = { fg = c.yellow },
    GitSignsDelete = { fg = c.purple },

    -- Snacks Picker
    SnacksPickerNormal = { fg = c.fg1, bg = bg_float },
    SnacksPickerBorder = { fg = c.fg0, bg = bg_float },
    SnacksPickerTitle = { fg = c.green, bg = bg_float, bold = true },
    SnacksPickerPrompt = { fg = c.green, bg = bg_float },
    SnacksPickerMatch = { fg = c.green, bold = true },
    SnacksPickerSelected = { fg = c.fg1, bg = bg_highlight, bold = true },
    SnacksPickerDir = { fg = c.fg0 },
    SnacksPickerFile = { fg = c.fg1 },
    SnacksPickerIcon = { fg = c.green_muted },
    SnacksPickerIconDirectory = { fg = c.green_dark },
    SnacksPickerRow = { fg = c.fg1 },
    SnacksPickerComment = { fg = c.fg0, italic = true },
    SnacksPickerIdx = { fg = c.fg0 },
    SnacksPickerPreview = { bg = bg },
    SnacksPickerCursorLine = { bg = bg_highlight },
    SnacksPickerListCursorLine = { bg = bg_highlight },

    -- Snacks Input
    SnacksInputNormal = { fg = c.fg1, bg = bg_float },
    SnacksInputBorder = { fg = c.fg0, bg = bg_float },
    SnacksInputTitle = { fg = c.green, bold = true },

    -- Snacks Notifier
    SnacksNotifierNormal = { fg = c.fg1, bg = bg_float },
    SnacksNotifierBorder = { fg = c.fg0 },
    SnacksNotifierInfo = { fg = c.green_muted },
    SnacksNotifierWarn = { fg = c.yellow },
    SnacksNotifierError = { fg = c.green_light },
    SnacksNotifierDebug = { fg = c.fg0 },
    SnacksNotifierTrace = { fg = c.purple },

    -- Snacks Dashboard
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

    -- Snacks Git
    SnacksGitAdd = { fg = c.green_muted },
    SnacksGitChange = { fg = c.yellow },
    SnacksGitDelete = { fg = c.purple },

    -- Snacks Indent
    SnacksIndent = { fg = c.bg3 },
    SnacksIndentScope = { fg = c.green_muted },
    SnacksIndentChunk = { fg = c.green_muted },

    -- Snacks Words (highlight references)
    SnacksWordsCurrentLine = { bg = bg_highlight },
    SnacksWordsCursor = { bg = bg_highlight, bold = true },
    SnacksWordsUnderline = { underline = true },

    -- Snacks Zen
    SnacksZen = { bg = bg },

    -- Snacks Win (generic window)
    SnacksWinNormal = { fg = c.fg1, bg = bg_float },
    SnacksWinBorder = { fg = c.fg0, bg = bg_float },

    -- Snacks Statuscolumn
    SnacksStatuscolumnMark = { fg = c.green },
    SnacksStatuscolumnFold = { fg = c.fg0 },

    -- Snacks Debug
    SnacksDebugPrint = { fg = c.green },

    -- Snacks Rename
    SnacksRename = { fg = c.green, bold = true },
    SnacksRenameMatch = { fg = c.green, underline = true },

    -- Snacks Dim (dimmed text)
    SnacksDim = { fg = c.fg0 },

    -- Snacks Scratch
    SnacksScratch = { fg = c.fg1, bg = bg_float },
    SnacksScratchKey = { fg = c.green },
    SnacksScratchDesc = { fg = c.fg1 },

    -- Snacks Profiler
    SnacksProfilerIconInfo = { fg = c.blue },
    SnacksProfilerBadge = { fg = c.bg1, bg = c.green },

    -- Snacks Terminal
    SnacksTerminal = { fg = c.fg1, bg = bg },
    SnacksTerminalBorder = { fg = c.fg0, bg = bg },
    SnacksTerminalTitle = { fg = c.green, bold = true },

    -- Snacks Lazygit
    SnacksLazygit = { fg = c.fg1, bg = bg },
    SnacksLazygitBorder = { fg = c.fg0, bg = bg },

    -- Telescope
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

    -- Nvim-Tree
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

    -- NERDTree
    NERDTreeDir = { fg = c.fg1 },
    NERDTreeDirSlash = { fg = c.fg0 },
    NERDTreeOpenable = { fg = c.green_muted },
    NERDTreeClosable = { fg = c.green_muted },
    NERDTreeFile = { fg = c.fg1 },
    NERDTreeExecFile = { fg = c.green },
    NERDTreeUp = { fg = c.fg0 },
    NERDTreeCWD = { fg = c.green, bold = true },

    -- LSP Saga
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

    -- LSP Trouble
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

    -- Git Gutter
    GitGutterAdd = { fg = c.green_muted },
    GitGutterChange = { fg = c.yellow },
    GitGutterDelete = { fg = c.purple },
    GitGutterChangeDelete = { fg = c.purple },

    -- git-messenger
    gitmessengerPopupNormal = { fg = c.fg1, bg = bg_float },
    gitmessengerHeader = { fg = c.green },
    gitmessengerHash = { fg = c.purple },
    gitmessengerHistory = { fg = c.fg0 },

    -- Which-Key
    WhichKey = { fg = c.green },
    WhichKeyGroup = { fg = c.teal },
    WhichKeySeparator = { fg = c.fg0 },
    WhichKeyDesc = { fg = c.fg1 },
    WhichKeyFloat = { bg = bg_float },
    WhichKeyBorder = { fg = c.fg0 },
    WhichKeyValue = { fg = c.fg0 },

    -- Indent-Blankline
    IndentBlanklineChar = { fg = c.bg3 },
    IndentBlanklineContextChar = { fg = c.green_muted },
    IndentBlanklineContextStart = { sp = c.green_muted, underline = true },
    IndentBlanklineSpaceChar = { fg = c.bg3 },
    IblIndent = { fg = c.bg3 },
    IblScope = { fg = c.green_muted },

    -- Dashboard
    DashboardHeader = { fg = c.green },
    DashboardFooter = { fg = c.fg0 },
    DashboardCenter = { fg = c.fg1 },
    DashboardShortCut = { fg = c.green },
    DashboardIcon = { fg = c.green_muted },
    DashboardKey = { fg = c.green },
    DashboardDesc = { fg = c.fg1 },

    -- BufferLine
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

    -- Lualine (mainly uses StatusLine, but some specific)
    StatusLine = { fg = c.fg1, bg = c.bg0 },
    StatusLineNC = { fg = c.fg0, bg = c.bg0 },

    -- Neogit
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

    -- vim-sneak
    Sneak = { fg = c.bg1, bg = c.green },
    SneakScope = { bg = bg_visual },

    -- lightspeed.nvim
    LightspeedLabel = { fg = c.green, bold = true, underline = true },
    LightspeedLabelOverlapped = { fg = c.teal, bold = true, underline = true },
    LightspeedLabelDistant = { fg = c.yellow, bold = true, underline = true },
    LightspeedShortcut = { fg = c.bg1, bg = c.green, bold = true },
    LightspeedMaskedChar = { fg = c.fg0 },
    LightspeedUnlabeledMatch = { fg = c.fg2, bold = true },
    LightspeedPendingOpArea = { bg = c.green_muted },
    LightspeedGreyWash = { fg = c.fg0 },

    -- leap.nvim
    LeapMatch = { fg = c.fg2, bold = true },
    LeapLabelPrimary = { fg = c.bg1, bg = c.green, bold = true },
    LeapLabelSecondary = { fg = c.bg1, bg = c.teal, bold = true },
    LeapBackdrop = { fg = c.fg0 },

    -- barbar.nvim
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

    -- nvim-notify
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

    -- mini.nvim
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

    -- aerial.nvim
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

    -- headlines.nvim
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
end

return M
