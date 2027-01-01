--!strict
-- Luau Multiplayer Toolkit
-- AbilityFramework
-- MIT License

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local CooldownManager = require(
    script.Parent.CooldownManager
)

local MovementController = require(
    script.Parent.MovementController
)

local AbilityFramework = {}

export type AbilityConfig = {
    Cooldown: number,
    StaminaCost: number,
    Execute: (Player) -> (),
    CanActivate: ((Player) -> boolean)?,
}

local abilities: {[string]: AbilityConfig} = {}
local disabled: {[string]: boolean} = {}
local active: {[number]: {[string]: boolean}} = {}

-- Restricts execution to the server.
local function assertServer()
    assert(
        RunService:IsServer(),
        "AbilityFramework requires server execution"
    )
end

-- Validates configuration numbers.
local function validNumber(value: number): boolean
    return value >= 0 and value < math.huge
end

-- Registers a reusable ability.
function AbilityFramework.Register(
    name: string,
    config: AbilityConfig
)
    assertServer()

    assert(#name > 0, "Ability name cannot be empty")

    assert(
        abilities[name] == nil,
        "Ability already registered"
    )

    assert(
        validNumber(config.Cooldown),
        "Invalid cooldown duration"
    )

    assert(
        validNumber(config.StaminaCost),
        "Invalid stamina cost"
    )

    assert(
        type(config.Execute) == "function",
        "Execute callback required"
    )

    abilities[name] = table.freeze(
        table.clone(config)
    )
end

-- Checks whether an ability exists.
function AbilityFramework.Exists(
    name: string
): boolean
    return abilities[name] ~= nil
end

-- Enables or disables an ability globally.
function AbilityFramework.SetEnabled(
    name: string,
    enabled: boolean
)
    assertServer()
    assert(abilities[name], "Unknown ability")

    disabled[name] = not enabled
end

-- Returns registered ability names.
function AbilityFramework.GetAbilities(): {string}
    local result: {string} = {}

    for name in pairs(abilities) do
        table.insert(result, name)
    end

    table.sort(result)

    return result
end

-- Returns remaining ability cooldown.
function AbilityFramework.GetCooldown(
    player: Player,
    name: string
): number
    assertServer()

    return CooldownManager.GetRemaining(
        player.UserId,
        name
    )
end

-- Attempts to activate an ability.
function AbilityFramework.Activate(
    player: Player,
    name: string
): (boolean, string)
    assertServer()

    local ability = abilities[name]

    if not ability then
        return false, "UnknownAbility"
    end

    if player.Parent ~= Players then
        return false, "InvalidPlayer"
    end

    if disabled[name] then
        return false, "Disabled"
    end

    local userId = player.UserId

    if not active[userId] then
        active[userId] = {}
    end

    local state = active[userId]

    if state[name] then
        return false, "AlreadyActive"
    end

    if not CooldownManager.IsReady(userId, name) then
        return false, "OnCooldown"
    end

    if MovementController.GetStamina(userId)
        < ability.StaminaCost then
        return false, "InsufficientStamina"
    end

    state[name] = true

    local condition = ability.CanActivate

    if condition then
        local success, allowed = pcall(
            condition,
            player
        )

        if not success or not allowed then
            state[name] = nil

            if not success then
                warn("Ability condition failed:", allowed)
                return false, "ConditionError"
            end

            return false, "ConditionNotMet"
        end
    end

    -- Revalidate after potentially yielding callbacks.
    if player.Parent ~= Players
        or active[userId] ~= state
        or abilities[name] ~= ability
        or disabled[name] then

        state[name] = nil
        return false, "ActivationCancelled"
    end

    local started = CooldownManager.TryStart(
        userId,
        name,
        ability.Cooldown
    )

    if not started then
        state[name] = nil
        return false, "OnCooldown"
    end

    local consumed = MovementController.TryConsume(
        userId,
        ability.StaminaCost
    )

    if not consumed then
        CooldownManager.Reset(userId, name)
        state[name] = nil

        return false, "InsufficientStamina"
    end

    local success, errorMessage = pcall(
        ability.Execute,
        player
    )

    state[name] = nil

    if not success then
        warn("Ability execution failed:", errorMessage)
        return false, "ExecutionError"
    end

    return true, "Activated"
end

-- Removes an ability from the registry.
function AbilityFramework.Unregister(
    name: string
)
    assertServer()

    abilities[name] = nil
    disabled[name] = nil
end

-- Clears stored player information.
function AbilityFramework.ClearPlayer(
    userId: number
)
    assertServer()

    active[userId] = nil

    CooldownManager.ClearPlayer(userId)
    MovementController.ClearPlayer(userId)
end

-- Automatically cleans up disconnected players.
if RunService:IsServer() then
    Players.PlayerRemoving:Connect(function(player)
        AbilityFramework.ClearPlayer(player.UserId)
    end)
end

return table.freeze(AbilityFramework)
