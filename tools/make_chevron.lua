-- Draws the chevron of the flight map's notice: a gold "^" with a dark
-- edge, pointing up at the point to fly to, and its glow. Two of them light
-- up in turn between the notice and the point, as the game's tutorial pointer
-- does for a quest objective (the user's video). That pointer
-- (NPE_TutorialPointerFrame) is not in Forever's client, so TrailMate draws
-- its own, in the same gold as the ring (tools/make_ring.lua).
--
-- Run it from the repository root (in the VM): lua tools/make_chevron.lua

local M = {}

M.SIZE = 32
-- The "^": its tip and the ends of its two arms, in pixels of the picture
-- (y down), half the width of an arm and the dark edge round it.
M.TIP = { 16, 9 }
M.LEFT, M.RIGHT = { 4, 23 }, { 28, 23 }
-- The dark edge draws the shape on the parchment (gold on it has little
-- contrast): 2 px, so it stays sharp at small interface scales.
M.HALF, M.EDGE = 2.5, 2.0

local GOLD = { 1.00, 0.80, 0.22 }
local DARK = { 0.23, 0.15, 0.00 }

local function clamp(v)
  return v < 0 and 0 or (v > 1 and 1 or v)
end

local function mix(a, b, t)
  return a + (b - a) * t
end

-- Distance from (x, y) to the segment a-b.
local function toSegment(x, y, a, b)
  local dx, dy = b[1] - a[1], b[2] - a[2]
  local t = clamp(((x - a[1]) * dx + (y - a[2]) * dy) / (dx * dx + dy * dy))
  local px, py = a[1] + t * dx, a[2] + t * dy
  return math.sqrt((x - px) ^ 2 + (y - py) ^ 2)
end

--- The chevron at pixel (px, py): r, g, b, a from 0 to 1.
function M.chevron(px, py)
  local x, y = px + 0.5, py + 0.5
  local d = math.min(toSegment(x, y, M.LEFT, M.TIP), toSegment(x, y, M.TIP, M.RIGHT))
  local alpha = clamp(M.HALF + M.EDGE + 0.5 - d)
  if alpha == 0 then
    return DARK[1], DARK[2], DARK[3], 0
  end
  -- Gold along the arms, the dark edge round them (antialiased).
  local edge = clamp(d - M.HALF + 0.5)
  return mix(GOLD[1], DARK[1], edge), mix(GOLD[2], DARK[2], edge), mix(GOLD[3], DARK[3], edge), alpha
end

-- The glow behind a lit chevron: a soft gold halo the same shape, in a
-- picture twice as wide (the same pixel size, the chevron in its middle),
-- so it spreads past the chevron's ends. It makes the chevron stand out on
-- the parchment, gold on gold (the user asked for livelier ones).
M.GLOW_SIZE = 64
M.GLOW_SHIFT = (M.GLOW_SIZE - M.SIZE) / 2
M.GLOW_PEAK, M.GLOW_SPREAD = 0.85, 6

--- The glow at pixel (px, py) of its picture: gold, with a soft alpha.
function M.glow(px, py)
  local x, y = px + 0.5 - M.GLOW_SHIFT, py + 0.5 - M.GLOW_SHIFT
  local d = math.min(toSegment(x, y, M.LEFT, M.TIP), toSegment(x, y, M.TIP, M.RIGHT))
  local spread = math.max(0, d - M.HALF) / M.GLOW_SPREAD
  -- Tapered to nothing before the picture's edge: no square, no hard rim.
  local cx, cy = px + 0.5, py + 0.5
  local rim = math.min(cx, cy, M.GLOW_SIZE - cx, M.GLOW_SIZE - cy)
  return GOLD[1], GOLD[2], GOLD[3], M.GLOW_PEAK * math.exp(-spread * spread) * clamp((rim - 1) / 6)
end

local function byte(v)
  return string.char(math.floor(clamp(v) * 255 + 0.5))
end

--- A picture (M.chevron by default, or M.glow with its size) as an
--- uncompressed 32-bit TGA file (rows bottom-up).
function M.tga(pixel, size)
  pixel, size = pixel or M.chevron, size or M.SIZE
  local s = size
  local out = { string.char(0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, s % 256, math.floor(s / 256), s % 256,
    math.floor(s / 256), 32, 8) }
  for py = s - 1, 0, -1 do
    local row = {}
    for px = 0, s - 1 do
      local r, g, b, a = pixel(px, py)
      row[#row + 1] = byte(b) .. byte(g) .. byte(r) .. byte(a)
    end
    out[#out + 1] = table.concat(row)
  end
  return table.concat(out)
end

if arg and arg[0] and arg[0]:match("make_chevron%.lua$") then
  local dir = arg[1] or "TrailMate/media"
  for name, pic in pairs({ Chevron = { M.chevron, M.SIZE }, ChevronGlow = { M.glow, M.GLOW_SIZE } }) do
    local path = dir .. "/" .. name .. ".tga"
    local file = assert(io.open(path, "wb"))
    file:write(M.tga(pic[1], pic[2]))
    file:close()
    print(path)
  end
end

return M
