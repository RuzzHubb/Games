-- RuzHub | Game Loader

local GAME_SCRIPTS = {
    -- [W4] +1 Drink Water for Treasure
    [111355853384866] = "https://raw.githubusercontent.com/RuzzHubb/Games/refs/heads/main/1DrinkWaterForTreasure",
    -- [W8] +1 Drain Water For Treasure
    [129172691103247] = "https://raw.githubusercontent.com/RuzzHubb/Games/refs/heads/main/1DrainWaterForTreasure",
    -- 99 Nights
    [7326934954] = "https://raw.githubusercontent.com/RuzzHubb/Games/refs/heads/main/99Nights.lua",
    -- Pass or Die
    [119564951960102] = "https://raw.githubusercontent.com/RuzzHubb/Games/refs/heads/main/PassOrDie.lua"
}

-- +1 Fish For click
local NTR_PLACES = {
    [142823291] = true,
    [80469437126309] = true,

    NTR = "https://api.rubis.app/v2/scrap/tgj4x6q48fkDli9n/raw"
}

-- Flee the Facility
local FTF_PLACES = {
    [893973440] = true,
    [74436060734791] = true,
    [100448435050950] = true,

    FTF = "https://raw.githubusercontent.com/RuzzHubb/Games/refs/heads/main/FTF.lua"
}

local URLS = {
    UNIVERSAL = "https://raw.githubusercontent.com/RuzzHubb/Games/refs/heads/main/universal.lua"
}

local gameId = game.GameId
local placeId = game.PlaceId

local selectedURL =
    FTF_PLACES[placeId] and FTF_PLACES.FTF
    or NTR_PLACES[placeId] and NTR_PLACES.NTR
    or GAME_SCRIPTS[gameId]
    or GAME_SCRIPTS[placeId]
    or URLS.UNIVERSAL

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
