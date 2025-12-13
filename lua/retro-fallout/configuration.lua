-- Color manipulation: hex/rgb/hsl conversion, darken, lighten, hue shift, saturation, transform
local M = {}

function M.hex_to_rgb(hex)
  hex = hex:gsub("#", "")
  return {
    r = tonumber(hex:sub(1, 2), 16),
    g = tonumber(hex:sub(3, 4), 16),
    b = tonumber(hex:sub(5, 6), 16),
  }
end

function M.rgb_to_hex(rgb)
  return string.format("#%02x%02x%02x",
    math.floor(math.min(255, math.max(0, rgb.r))),
    math.floor(math.min(255, math.max(0, rgb.g))),
    math.floor(math.min(255, math.max(0, rgb.b)))
  )
end

function M.rgb_to_hsl(rgb)
  local r, g, b = rgb.r / 255, rgb.g / 255, rgb.b / 255
  local max, min = math.max(r, g, b), math.min(r, g, b)
  local h, s, l = 0, 0, (max + min) / 2

  if max ~= min then
    local d = max - min
    s = l > 0.5 and d / (2 - max - min) or d / (max + min)

    if max == r then
      h = (g - b) / d + (g < b and 6 or 0)
    elseif max == g then
      h = (b - r) / d + 2
    else
      h = (r - g) / d + 4
    end
    h = h / 6
  end

  return { h = h * 360, s = s, l = l }
end

function M.hsl_to_rgb(hsl)
  local h, s, l = hsl.h / 360, hsl.s, hsl.l

  if s == 0 then
    local v = math.floor(l * 255)
    return { r = v, g = v, b = v }
  end

  local function hue_to_rgb(p, q, t)
    if t < 0 then t = t + 1 end
    if t > 1 then t = t - 1 end
    if t < 1/6 then return p + (q - p) * 6 * t end
    if t < 1/2 then return q end
    if t < 2/3 then return p + (q - p) * (2/3 - t) * 6 end
    return p
  end

  local q = l < 0.5 and l * (1 + s) or l + s - l * s
  local p = 2 * l - q

  return {
    r = math.floor(hue_to_rgb(p, q, h + 1/3) * 255),
    g = math.floor(hue_to_rgb(p, q, h) * 255),
    b = math.floor(hue_to_rgb(p, q, h - 1/3) * 255),
  }
end

function M.darken(hex, multiplier)
  local rgb = M.hex_to_rgb(hex)
  return M.rgb_to_hex({
    r = rgb.r * multiplier,
    g = rgb.g * multiplier,
    b = rgb.b * multiplier,
  })
end

function M.lighten(hex, multiplier)
  local rgb = M.hex_to_rgb(hex)
  return M.rgb_to_hex({
    r = rgb.r + (255 - rgb.r) * (multiplier - 1),
    g = rgb.g + (255 - rgb.g) * (multiplier - 1),
    b = rgb.b + (255 - rgb.b) * (multiplier - 1),
  })
end

function M.shift_hue(hex, degrees)
  local rgb = M.hex_to_rgb(hex)
  local hsl = M.rgb_to_hsl(rgb)
  hsl.h = (hsl.h + degrees) % 360
  if hsl.h < 0 then hsl.h = hsl.h + 360 end
  return M.rgb_to_hex(M.hsl_to_rgb(hsl))
end

function M.saturate(hex, multiplier)
  local rgb = M.hex_to_rgb(hex)
  local hsl = M.rgb_to_hsl(rgb)
  hsl.s = math.min(1, math.max(0, hsl.s * multiplier))
  return M.rgb_to_hex(M.hsl_to_rgb(hsl))
end

function M.adjust_lightness(hex, multiplier)
  local rgb = M.hex_to_rgb(hex)
  local hsl = M.rgb_to_hsl(rgb)
  hsl.l = math.min(1, math.max(0, hsl.l * multiplier))
  return M.rgb_to_hex(M.hsl_to_rgb(hsl))
end

function M.dim(hex, lightness_mult, saturation_mult)
  local rgb = M.hex_to_rgb(hex)
  local hsl = M.rgb_to_hsl(rgb)
  hsl.l = math.min(1, math.max(0, hsl.l * (lightness_mult or 1)))
  hsl.s = math.min(1, math.max(0, hsl.s * (saturation_mult or 1)))
  return M.rgb_to_hex(M.hsl_to_rgb(hsl))
end

function M.transform(hex, opts)
  opts = opts or {}
  local rgb = M.hex_to_rgb(hex)
  local hsl = M.rgb_to_hsl(rgb)

  if opts.hue_shift then
    hsl.h = (hsl.h + opts.hue_shift) % 360
    if hsl.h < 0 then hsl.h = hsl.h + 360 end
  end

  if opts.saturation then
    hsl.s = math.min(1, math.max(0, hsl.s * opts.saturation))
  end

  if opts.lightness then
    hsl.l = math.min(1, math.max(0, hsl.l * opts.lightness))
  end

  return M.rgb_to_hex(M.hsl_to_rgb(hsl))
end

function M.transform_palette(palette, opts)
  local result = {}
  for key, hex in pairs(palette) do
    result[key] = M.transform(hex, opts)
  end
  return result
end

return M
