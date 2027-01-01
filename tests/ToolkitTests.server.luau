--!strict
-- 0PB Labs
-- Luau Multiplayer Toolkit
-- Automated Test Suite
-- Run in an isolated Roblox Studio test environment.

local RunService = game:GetService("RunService")

if not RunService:IsStudio() then
    return
end

local Toolkit =
    game.ServerScriptService.MultiplayerToolkit

local Cooldowns = require(
    Toolkit.CooldownManager
)

local Movement = require(
    Toolkit.MovementController
)

local Hitbox = require(
    game.ReplicatedStorage.HitboxSystem
)

local Abilities = require(
    Toolkit.AbilityFramework
)

local passed = 0
local failed = 0

local function test(
    name: string,
    callback: () -> ()
)
    local success, message = pcall(callback)

    if success then
        passed += 1
        print("[PASS]", name)
    else
        failed += 1
        warn("[FAIL]", name, message)
    end
end

local userId = 100000001
local secondId = 100000002

-- Cooldown tests

test("New cooldown is available", function()
    assert(Cooldowns.IsReady(userId, "Dash"))
end)

test("Cooldown activation", function()
    assert(Cooldowns.TryStart(userId, "Dash", 10))
end)

test("Duplicate cooldown prevention", function()
    assert(not Cooldowns.TryStart(userId, "Dash", 10))
end)

test("Independent player cooldowns", function()
    assert(Cooldowns.IsReady(secondId, "Dash"))
end)

test("Cooldown reset", function()
    Cooldowns.Reset(userId, "Dash")
    assert(Cooldowns.IsReady(userId, "Dash"))
end)

test("Invalid cooldown rejection", function()
    local success = pcall(function()
        Cooldowns.TryStart(userId, "Test", -5)
    end)

    assert(not success)
end)

-- Hitbox tests

test("Sphere intersection", function()
    assert(Hitbox.InSphere(
        Vector3.zero,
        Vector3.new(2, 0, 0),
        5
    ))
end)

test("Outside sphere rejection", function()
    assert(not Hitbox.InSphere(
        Vector3.zero,
        Vector3.new(10, 0, 0),
        5
    ))
end)

test("Sphere boundary detection", function()
    assert(Hitbox.InSphere(
        Vector3.zero,
        Vector3.new(5, 0, 0),
        5
    ))
end)

test("Box intersection", function()
    assert(Hitbox.InBox(
        CFrame.new(),
        Vector3.new(10, 10, 10),
        Vector3.new(2, 2, 2)
    ))
end)

test("Swept projectile detection", function()
    assert(Hitbox.SweptSphere(
        Vector3.zero,
        Vector3.new(20, 0, 0),
        Vector3.new(10, 0, 0),
        1
    ))
end)

test("Zero-length segment", function()
    local result = Hitbox.ClosestPointOnSegment(
        Vector3.zero,
        Vector3.zero,
        Vector3.new(5, 0, 0)
    )

    assert(result == Vector3.zero)
end)

-- Movement tests
-- Assumes default movement configuration.

test("Initial stamina", function()
    assert(Movement.GetStamina(userId) == 100)
end)

test("Stamina consumption", function()
    assert(Movement.TryConsume(userId, 20))
    assert(Movement.GetStamina(userId) == 80)
end)

test("Insufficient stamina rejection", function()
    assert(not Movement.TryConsume(userId, 500))
end)

test("Stamina restoration", function()
    Movement.Restore(userId)
    assert(Movement.GetStamina(userId) == 100)
end)

test("Sprint speed calculation", function()
    local speed = Movement.Update(
        userId, true, true, 1
    )

    assert(speed == 24)
    assert(Movement.IsSprinting(userId))
end)

test("Exhaustion detection", function()
    Movement.Update(userId, true, true, 10)
    assert(Movement.IsExhausted(userId))
end)

-- Ability framework tests

local testAbility = "__ToolkitTestAbility"

test("Ability registration", function()
    Abilities.Register(testAbility, {
        Cooldown = 3,
        StaminaCost = 10,

        Execute = function(_player)
            return
        end,
    })

    assert(Abilities.Exists(testAbility))
end)

test("Duplicate registration rejection", function()
    local success = pcall(function()
        Abilities.Register(testAbility, {
            Cooldown = 3,
            StaminaCost = 10,

            Execute = function(_player)
                return
            end,
        })
    end)

    assert(not success)
end)

test("Ability removal", function()
    Abilities.Unregister(testAbility)
    assert(not Abilities.Exists(testAbility))
end)

-- Cleanup

Cooldowns.ClearPlayer(userId)
Cooldowns.ClearPlayer(secondId)
Movement.ClearPlayer(userId)
Movement.ClearPlayer(secondId)
Abilities.Unregister(testAbility)

-- Results

print("Luau Multiplayer Toolkit Test Results")
print("Passed:", passed)
print("Failed:", failed)
print("Total:", passed + failed)

if failed > 0 then
    error("One or more toolkit tests failed")
end

print("All scheduled tests passed")
