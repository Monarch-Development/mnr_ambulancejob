-- (c) 2025 Monarch Development | https://github.com/Monarch-Development/mnr_ambulancejob
-- The use of the following code is prohibited, comments are only meant to explain what the script does

---@description Game event triggered when an entity is damaged.
---@param name string
---@param args table
AddEventHandler('gameEventTriggered', function(name, args)
    if name ~= 'CEventNetworkEntityDamage' then
        return
    end

    local damaged, damager, fatal, weapon = args[1], args[2], args[4], args[7]

    ---@description Early return method to avoid execution of a lot of functions

    -- use of the argument as first (Fatality Check)
    if not fatal then
        return
    end

    -- 1. [FUNCTION] excluding not Ped damages (Ped Check)
    if not IsEntityAPed(damaged) then
        return
    end

    -- 2. [FUNCTION] excluding not Player damages (Player Check)
    if not IsPedAPlayer(damaged) then
        return
    end

    -- 3. [FUNCTION] excluding other players damages (Me Check)
    if NetworkGetPlayerIndexFromPed(damaged) ~= cache.playerId then
        return
    end

    -- 4. [FUNCTION] excluding false positives (Dead Check)
    if not IsPedDeadOrDying(damaged, true) or not IsEntityDead(cache.ped) then
        return
    end

    ---@todo Log and death function execution
end)