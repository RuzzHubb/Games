
-- RuzHub | Universal Loader

local GAME_SCRIPTS = {
    [7326934954] = {
        Name = "99 Nights in the Forest",
        URL = "https://raw.githubusercontent.com/RuzzHubb/Games/refs/heads/main/99Nights.lua"
    }
}

local UNIVERSAL_URL =
    "https://raw.githubusercontent.com/RuzzHubb/Games/refs/heads/main/universal.lua"

local function LoadSource(url)
    local success, err = pcall(function()
        local source = game:HttpGet(url)
        local execute = loadstring(source)

        assert(execute, "Failed to compile source")
        execute()
    end)

    if not success then
        warn("[RuzHub] Failed to load source:", err)
        return false
    end

    return true
end

local gameId = game.GameId
local placeId = game.PlaceId

local selectedScript = GAME_SCRIPTS[gameId]

if selectedScript then
    print("[RuzHub] Game detected:", selectedScript.Name)
    print("[RuzHub] GameId:", gameId)
    print("[RuzHub] PlaceId:", placeId)

    if not LoadSource(selectedScript.URL) then
        warn("[RuzHub] Loading universal script...")
        LoadSource(UNIVERSAL_URL)
    end
else
    print("[RuzHub] Unsupported game. Loading universal...")
    LoadSource(UNIVERSAL_URL)
end
