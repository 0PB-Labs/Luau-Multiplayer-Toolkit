--!strict
-- Luau Multiplayer Toolkit
-- CooldownManager
-- MIT License

local CooldownManager = {}

type CooldownMap = {[string]: number}
type PlayerCooldowns = {[number]: CooldownMap}

local cooldowns: PlayerCooldowns = {}

-- Returns remaining cooldown in seconds.
function CooldownManager.GetRemaining(
    userId: number,
    ability: string
): number
    local data = cooldowns[userId]

    if not data then
        return 0
    end

    local expiry = data[ability]

    if not expiry then
        return 0
    end

    local remaining = expiry - os.clock()

    if remaining <= 0 then
        data[ability] = nil
        return 0
    end

    return remaining
end

-- Checks whether an ability is available.
function CooldownManager.IsReady(
    userId: number,
    ability: string
): boolean
    return CooldownManager.GetRemaining(
        userId, ability
    ) == 0
end

-- Starts a cooldown if the ability is ready.
function CooldownManager.TryStart(
    userId: number,
    ability: string,
    duration: number
): boolean
    assert(
        duration >= 0 and duration < math.huge,
        "Duration must be finite and non-negative"
    )

    if not CooldownManager.IsReady(userId, ability) then
        return false
    end

    if not cooldowns[userId] then
        cooldowns[userId] = {}
    end

    cooldowns[userId][ability] = os.clock() + duration

    return true
end

-- Resets an individual ability cooldown.
function CooldownManager.Reset(
    userId: number,
    ability: string
)
    local data = cooldowns[userId]

    if data then
        data[ability] = nil
    end
end

-- Removes all cooldowns associated with a player.
function CooldownManager.ClearPlayer(userId: number)
    cooldowns[userId] = nil
end

-- Clears all stored cooldowns.
function CooldownManager.ClearAll()
    table.clear(cooldowns)
end

return CooldownManager
