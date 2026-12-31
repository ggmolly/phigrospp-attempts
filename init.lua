-- attempts: "Attempt N" under the pause button during a song. N starts at 1 on a chart and goes up with every retry,
-- until the player goes back to a menu

local say = phigrospp.ui.hud("left")

local tried, count -- the chart being tried (its id and difficulty) and its attempt
local counts

local function show() say("Attempt " .. count) end

-- a retry that reloads the level (Instant restart off, the result screen's) starts a song of the same chart again
on("song", function(chart)
  counts = phigrospp.counts() -- not a replay, whose replaying() is only true once it plays
  if not counts then return end
  local this = chart.id .. "." .. chart.difficulty
  count = this == tried and count + 1 or 1
  tried = this
  show()
end)

on("restart", function()
  if not counts then return end
  count = count + 1
  show()
end)

on("scene", function(name)
  if name ~= "Level" and name ~= "LevelOver" then tried = nil end
end)
