-- The group finder's dungeon activities -> the dungeons of data/Dungeons.lua
-- (by their id). Read from the game client of WoW Forever 1.60.1 with
-- /tm lfg (category 2, "Dungeons"): the ids are the client's and do not
-- change with its language, so the dungeon is found in any language.
--
-- Not here: The Stockade (the group finder has no activity for it), and
-- the dungeons that are new in Forever (Hall of Thanes, Ruins of Lordaeron,
-- Excavation Site: Wetlands, City of Dalaran, The Drowned City, Krol'dok
-- Stronghold, Alcaz Prison, Blackmaw Hold, The Shaper's Terrace: activities
-- 1978-1986), which data/Dungeons.lua does not have yet.

local _, ns = ...

ns.GROUP_FINDER = {
  [798] = 2437, -- Ragefire Chasm
  [799] = 1581, -- Deadmines
  [796] = 718, -- Wailing Caverns
  [800] = 209, -- Shadowfang Keep
  [801] = 719, -- Blackfathom Deeps
  [803] = 721, -- Gnomeregan
  [804] = 491, -- Razorfen Kraul
  [805] = 796, -- Scarlet Monastery - Graveyard
  [829] = 796, -- Scarlet Monastery - Library
  [827] = 796, -- Scarlet Monastery - Armory
  [828] = 796, -- Scarlet Monastery - Cathedral
  [806] = 722, -- Razorfen Downs
  [807] = 1337, -- Uldaman
  [808] = 1176, -- Zul'Farrak
  [809] = 2100, -- Maraudon
  [810] = 1477, -- Sunken Temple (The Temple of Atal'Hakkar)
  [811] = 1584, -- Blackrock Depths
  [812] = 1583, -- Lower Blackrock Spire
  [837] = 1583, -- Upper Blackrock Spire
  [813] = 2557, -- Dire Maul (East)
  [814] = 2557, -- Dire Maul (West)
  [815] = 2557, -- Dire Maul (North)
  [797] = 2057, -- Scholomance
  [816] = 2017, -- Stratholme (Main Gate)
  [1603] = 2017, -- Stratholme (Service Gate)
}
