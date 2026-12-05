-- attempts: "Attempt N" under the pause button during a song. N starts at 1 on a chart and goes up with every retry,
-- until the player goes back to a menu

local ui = phigrospp.ui

local tried, count -- the chart being tried (its id and difficulty) and its attempt
local label

local function show() label.text = "Attempt " .. count end

-- a retry that reloads the level (Instant restart off, the result screen's) starts a song of the same chart again
on("song", function(chart)
  label = nil
  if not phigrospp.counts() then return end -- a replay, whose replaying() is only true once it plays
  local this = chart.id .. "." .. chart.difficulty
  count = this == tried and count + 1 or 1
  tried = this
  local u = CS.UnityEngine.Screen.height / 1080
  local canvas = ui.overlay("attempts", 32000).transform
  label = ui.text(canvas, "attempts-label", ui.scoreFont(), { 36 * u, 920 * u }, { 0, 0 }, 28 * u, 3) -- MiddleLeft
  show()
end)

on("restart", function()
  if not label then return end
  count = count + 1
  show()
end)

-- the pause menu blurs the game's own texts, this one would stay sharp over it
on("pause", function() if label then label.enabled = false end end)
on("resume", function() if label then label.enabled = true end end)

on("scene", function(name)
  if name ~= "Level" and name ~= "LevelOver" then tried = nil end
end)
