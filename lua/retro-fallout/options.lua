-- Colors organized by semantic role: bg, highlight (bright), dimmed (muted), neutral
local M = {}

M.bg = {
  darkest = "#050804",
  normal = "#0A0F09",
  highlight = "#0F1A0D",
  visual = "#1A2A1A",
  cursor_line = "#152515",
}

M.highlight = {
  fg = "#95FF80",
  green = "#95FF80",
  green_light = "#7BCF6B",
  teal = "#00B25E",
  yellow = "#FAFF00",
  blue = "#4692EA",
}

M.dimmed = {
  fg = "#4e8e4f",
  green = "#003b10",
  green_dark = "#1e3721",
  teal = "#249a68",
  purple = "#513C67",
  amber = "#a08060",
  yellow = "#B0B400",
  yellow_muted = "#d7d7af",
  dark_muted = "#487041",
}

M.neutral = {
  fg = "#8ACC8A",
  line_nr = "#62A058",
}

return M
