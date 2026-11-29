-- The flight mark's pictures (tools/make_ring.lua) and the files it made.

describe("flight mark pictures", function()
  local art = dofile("tools/make_ring.lua")

  it("is a thin gold ring with a dark edge, clear inside and outside", function()
    local c = art.CENTER
    local _, _, _, inside = art.ring(c, c)
    local _, _, _, corner = art.ring(0, 0)
    assert.equals(0, inside)
    assert.equals(0, corner)
    -- The ring's middle is gold; just past its gold, the dark edge.
    local r, g, b, a = art.ring(c + art.RING_R, c)
    assert.is_true(r > 0.9 and g > 0.7 and b < 0.4 and a == 1)
    r, g = art.ring(c + art.RING_R + art.RING_HALF + 1, c)
    assert.is_true(r < 0.5 and g < 0.4)
  end)

  it("glows softly and fades to nothing before the picture's edge (no square)", function()
    local c = art.CENTER
    local _, _, _, at = art.glow(c + art.GLOW_R, c)
    local _, _, _, mid = art.glow(c + art.GLOW_R - art.GLOW_SPREAD, c)
    assert.is_true(at > 0.95)
    assert.is_true(mid > 0.2 and mid < 0.5)
    for _, p in ipairs({ { 0, 0 }, { 0, c }, { c, 0 }, { art.SIZE - 1, c } }) do
      local _, _, _, a = art.glow(p[1], p[2])
      assert.equals(0, a)
    end
  end)

  it("draws a gold chevron pointing up, clear inside its arms and in the corners", function()
    local chev = dofile("tools/make_chevron.lua")
    -- On the tip and along an arm: gold.
    local r, g, b, a = chev.chevron(chev.TIP[1], chev.TIP[2])
    assert.is_true(r > 0.9 and g > 0.7 and b < 0.4 and a == 1)
    local mx, my = (chev.TIP[1] + chev.LEFT[1]) / 2, (chev.TIP[2] + chev.LEFT[2]) / 2
    assert.is_true(select(4, chev.chevron(math.floor(mx), math.floor(my))) > 0.9)
    -- Under the tip, between the arms, and above it: nothing.
    for _, p in ipairs({ { 16, 20 }, { 16, 2 }, { 0, 0 }, { 31, 31 }, { 0, 31 } }) do
      local _, _, _, clear = chev.chevron(p[1], p[2])
      assert.equals(0, clear, p[1] .. "," .. p[2])
    end
    -- It points up: the topmost painted pixel is by the tip.
    local top
    for py = 0, chev.SIZE - 1 do
      for px = 0, chev.SIZE - 1 do
        local _, _, _, here = chev.chevron(px, py)
        if not top and here > 0 then
          top = { px, py }
        end
      end
    end
    assert.is_true(math.abs(top[1] - chev.TIP[1]) <= 3)
    -- And the file the addon loads is this picture.
    local file = assert(io.open("TrailMate/media/Chevron.tga", "rb"))
    local data = file:read("*a")
    file:close()
    assert.equals(chev.tga(), data)
  end)

  it("glows behind a chevron in its shape, fading to nothing before the edge (no square)", function()
    local chev = dofile("tools/make_chevron.lua")
    local s = chev.GLOW_SHIFT
    -- Strongest on the chevron itself (its tip, in the bigger picture).
    local _, _, _, at = chev.glow(chev.TIP[1] + s, chev.TIP[2] + s)
    assert.is_true(math.abs(at - chev.GLOW_PEAK) < 0.01)
    -- Softer a little way off, nothing far off nor at the picture's edge.
    local _, _, _, near = chev.glow(chev.TIP[1] + s, chev.TIP[2] + s - 7)
    assert.is_true(near > 0.1 and near < 0.6)
    for _, p in ipairs({ { 0, 0 }, { 63, 63 }, { 0, 40 }, { 32, 63 } }) do
      local _, _, _, a = chev.glow(p[1], p[2])
      assert.is_true(a < 0.01, p[1] .. "," .. p[2])
    end
    local file = assert(io.open("TrailMate/media/ChevronGlow.tga", "rb"))
    local data = file:read("*a")
    file:close()
    assert.equals(chev.tga(chev.glow, chev.GLOW_SIZE), data)
  end)

  it("matches the files the addon loads", function()
    for name, pixel in pairs({ Ring = art.ring, Glow = art.glow }) do
      local file = assert(io.open("TrailMate/media/" .. name .. ".tga", "rb"))
      local data = file:read("*a")
      file:close()
      assert.equals(art.tga(pixel), data)
    end
  end)
end)
