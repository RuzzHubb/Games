-- RuzHub | Game Loader

local GAME_SCRIPTS = {
    [7326934954] = "https://raw.githubusercontent.com/RuzzHubb/Games/refs/heads/main/99Nights.lua",

    [119564951960102] = "https://raw.githubusercontent.com/RuzzHubb/Games/refs/heads/main/PassOrDie.lua"
}

local UNIVERSAL_URL = "https://raw.githubusercontent.com/RuzzHubb/Games/refs/heads/main/universal.lua"

local gameId = game.GameId
local placeId = game.PlaceId

local selectedURL = GAME_SCRIPTS[gameId]
    or GAME_SCRIPTS[placeId]
    or UNIVERSAL_URL

print("[RuzHub] GameId:", gameId)
print("[RuzHub] PlaceId:", placeId)
print("[RuzHub] Selected:", selectedURL)

local success, err = pcall(function()
    local source = game:HttpGet(selectedURL)
    local execute = loadstring(source)

    assert(execute, "Failed to compile source")
    execute()
end)

if not success then
    warn("[RuzHub] Loader error:", err)
end
