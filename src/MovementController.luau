--!strict
-- Luau Multiplayer Toolkit
-- MovementController
-- MIT License

local MovementController = {}

export type MovementConfig = {
    WalkSpeed: number,
    SprintSpeed: number,
    MaxStamina: number,
    DrainRate: number,
    RegenRate: number,
    RecoveryThreshold: number,
}

type PlayerState = {
    Stamina: number,
    Sprinting: boolean,
    Exhausted: boolean,
}

local config: MovementConfig = {
    WalkSpeed = 16,
    SprintSpeed = 24,
    MaxStamina = 100,
    DrainRate = 15,
    RegenRate = 10,
    RecoveryThreshold = 25,
}

local players: {[number]: PlayerState} = {}

-- Validates numeric configuration values.
local function valid(value: number): boolean
    return value >= 0 and value < math.huge
end

-- Retrieves or creates player movement data.
local function getState(userId: number): PlayerState
    local state = players[userId]

    if not state then
        state = {
            Stamina = config.MaxStamina,
            Sprinting = false,
            Exhausted = false,
        }

        players[userId] = state
    end

    return state
end

-- Applies custom movement settings.
function MovementController.Configure(
    settings: MovementConfig
)
    assert(valid(settings.WalkSpeed))
    assert(valid(settings.SprintSpeed))
    assert(valid(settings.MaxStamina))
    assert(valid(settings.DrainRate))
    assert(valid(settings.RegenRate))
    assert(valid(settings.RecoveryThreshold))

    assert(settings.MaxStamina > 0)
    assert(settings.RecoveryThreshold > 0)
    assert(
        settings.RecoveryThreshold <= settings.MaxStamina
    )
    assert(
        settings.SprintSpeed >= settings.WalkSpeed
    )

    config = table.clone(settings)

    for _, state in pairs(players) do
        state.Stamina = math.min(
            state.Stamina,
            config.MaxStamina
        )
    end
end

-- Updates stamina and returns desired movement speed.
-- Call from a server-controlled update loop.
function MovementController.Update(
    userId: number,
    wantsSprint: boolean,
    isMoving: boolean,
    deltaTime: number
): number
    assert(valid(deltaTime), "Invalid delta time")

    local state = getState(userId)

    if state.Stamina >= config.RecoveryThreshold then
        state.Exhausted = false
    end

    local canSprint =
        wantsSprint
        and isMoving
        and not state.Exhausted
        and state.Stamina > 0

    if canSprint then
        state.Stamina = math.max(
            0,
            state.Stamina - config.DrainRate * deltaTime
        )

        state.Sprinting = true

        if state.Stamina <= 0 then
            state.Exhausted = true
            state.Sprinting = false
        end
    else
        state.Sprinting = false

        state.Stamina = math.min(
            config.MaxStamina,
            state.Stamina + config.RegenRate * deltaTime
        )

        if state.Stamina >= config.RecoveryThreshold then
            state.Exhausted = false
        end
    end

    if state.Sprinting then
        return config.SprintSpeed
    end

    return config.WalkSpeed
end

-- Returns current stamina.
function MovementController.GetStamina(
    userId: number
): number
    return getState(userId).Stamina
end

-- Returns stamina percentage from 0 to 100.
function MovementController.GetStaminaPercentage(
    userId: number
): number
    return (
        getState(userId).Stamina / config.MaxStamina
    ) * 100
end

-- Checks whether the player is sprinting.
function MovementController.IsSprinting(
    userId: number
): boolean
    return getState(userId).Sprinting
end

-- Checks whether the player is exhausted.
function MovementController.IsExhausted(
    userId: number
): boolean
    return getState(userId).Exhausted
end

-- Consumes stamina for additional actions.
function MovementController.TryConsume(
    userId: number,
    amount: number
): boolean
    assert(valid(amount), "Invalid stamina cost")

    local state = getState(userId)

    if state.Stamina < amount then
        return false
    end

    state.Stamina -= amount

    if state.Stamina <= 0 then
        state.Exhausted = true
        state.Sprinting = false
    end

    return true
end

-- Restores stamina to maximum.
function MovementController.Restore(
    userId: number
)
    local state = getState(userId)

    state.Stamina = config.MaxStamina
    state.Exhausted = false
end

-- Removes stored player data.
function MovementController.ClearPlayer(
    userId: number
)
    players[userId] = nil
end

-- Removes all movement data.
function MovementController.ClearAll()
    table.clear(players)
end

return table.freeze(MovementController)
