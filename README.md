# Luau Multiplayer Toolkit

![Language](https://img.shields.io/badge/Language-Luau-00A2FF)
![Platform](https://img.shields.io/badge/Platform-Roblox-red)
![License](https://img.shields.io/badge/License-MIT-green)
![Status](https://img.shields.io/badge/Status-Experimental-orange)

An open-source collection of modular Luau utilities designed to simplify multiplayer game development on Roblox.

Developed and maintained by [0PB Labs](https://github.com/0PB-Labs).

> **Development Status:** Experimental. Runtime testing and cross-platform validation are pending.

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Modules](#modules)
- [Installation](#installation)
- [Usage Examples](#usage-examples)
- [API Reference](#api-reference)
- [Architecture](#architecture)
- [Security](#security)
- [Roadmap](#roadmap)
- [Contributing](#contributing)
- [License](#license)

---

## Overview

Luau Multiplayer Toolkit aims to simplify the development of multiplayer gameplay systems by providing reusable, configurable and independently maintained components.

The project focuses on reducing repetitive development work while encouraging structured, maintainable game architecture.

Designed for:

- Independent game developers
- Roblox development teams
- Multiplayer gameplay programmers
- Developers learning Luau
- Open-source contributors

---

## Features

- Modular architecture
- Strict Luau type annotations
- Per-player state management
- Server-side ability execution
- Configurable cooldown management
- Stamina and exhaustion mechanics
- Geometric hit detection
- Cross-platform input handling
- Dynamic action binding
- Player data cleanup
- No external package dependencies

---

## Modules

| Module | Purpose | Environment |
|---|---|---|
| [AbilityFramework](src/AbilityFramework.luau) | Ability registration and execution | Server |
| [CooldownManager](src/CooldownManager.luau) | Cooldown management | Server recommended |
| [HitboxSystem](src/HitboxSystem.luau) | Geometric hit detection | Shared |
| [InputAdapter](src/InputAdapter.luau) | Cross-platform controls | Client |
| [MovementController](src/MovementController.luau) | Movement and stamina | Server recommended |

### AbilityFramework

A configurable framework for registering and executing gameplay abilities.

- Custom activation conditions
- Automatic cooldown enforcement
- Stamina consumption
- Duplicate activation prevention
- Protected callback execution
- Runtime enabling and disabling
- Player cleanup

### CooldownManager

A lightweight utility for managing independent ability cooldowns across multiple players.

- Expiry tracking
- Remaining duration calculations
- Individual ability resets
- Global resets
- Duration validation

### HitboxSystem

A collection of mathematical utilities for geometric intersection calculations.

- Spherical hit detection
- Rotated bounding boxes
- Sphere overlap calculations
- Swept sphere detection
- Closest-point calculations
- Distance measurements

### InputAdapter

A unified input management interface built around Roblox input services.

- Keyboard and mouse controls
- Gamepad support
- Touchscreen action buttons
- Dynamic input detection
- Configurable button positioning
- Runtime action rebinding

### MovementController

A configurable movement state management module.

- Sprinting mechanics
- Stamina consumption
- Automatic regeneration
- Exhaustion thresholds
- Configurable movement speeds
- Custom action stamina costs

---

## Installation

### Requirements

- Roblox Studio
- Luau
- Basic understanding of ModuleScripts
- Basic understanding of client-server architecture

### Clone Repository

```bash
git clone https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit.git
```

### Manual Installation

1. Download or clone this repository.
2. Open your experience in Roblox Studio.
3. Create a MultiplayerToolkit folder inside ServerScriptService.
4. Create the corresponding ModuleScripts.
5. Copy each source file into its ModuleScript.
6. Place client and shared modules inside ReplicatedStorage.

### Recommended Structure

```text
ServerScriptService
└── MultiplayerToolkit
    ├── AbilityFramework
    ├── CooldownManager
    └── MovementController

ReplicatedStorage
├── HitboxSystem
└── InputAdapter
```

ModuleScript names should exclude the .luau extension.

AbilityFramework requires CooldownManager and MovementController to exist within the same folder.

---

## Usage Examples

The following examples demonstrate intended usage and are pending runtime validation.

### Cooldown Management

```lua
local ServerScriptService =
    game:GetService("ServerScriptService")

local Toolkit =
    ServerScriptService.MultiplayerToolkit

local Cooldowns = require(
    Toolkit.CooldownManager
)

local userId = 12345

if Cooldowns.TryStart(userId, "Dash", 3) then
    print("Dash activated")
else
    print("Ability unavailable")
end
```

### Hit Detection

```lua
local ReplicatedStorage =
    game:GetService("ReplicatedStorage")

local Hitbox = require(
    ReplicatedStorage.HitboxSystem
)

local origin = Vector3.new(0, 5, 0)
local target = Vector3.new(3, 5, 0)

local detected = Hitbox.InSphere(
    origin,
    target,
    5
)

print(detected)
```

### Projectile Intersection

```lua
local Hitbox = require(
    game.ReplicatedStorage.HitboxSystem
)

local previous = Vector3.new(0, 0, 0)
local current = Vector3.new(20, 0, 0)
local target = Vector3.new(10, 0, 0)

local hit = Hitbox.SweptSphere(
    previous,
    current,
    target,
    2
)

print("Intersection:", hit)
```

### Ability Registration

```lua
local Toolkit =
    game.ServerScriptService.MultiplayerToolkit

local Abilities = require(
    Toolkit.AbilityFramework
)

Abilities.Register("Dash", {
    Cooldown = 3,
    StaminaCost = 15,

    CanActivate = function(player)
        return player.Character ~= nil
    end,

    Execute = function(player)
        print(player.Name .. " activated Dash")

        -- Add custom gameplay logic here.
    end,
})
```

### Movement Configuration

```lua
local Toolkit =
    game.ServerScriptService.MultiplayerToolkit

local Movement = require(
    Toolkit.MovementController
)

Movement.Configure({
    WalkSpeed = 16,
    SprintSpeed = 24,
    MaxStamina = 100,
    DrainRate = 15,
    RegenRate = 10,
    RecoveryThreshold = 25,
})
```

### Cross-Platform Controls

```lua
local Input = require(
    game.ReplicatedStorage.InputAdapter
)

Input.Bind("Dash", {
    Inputs = {
        Enum.KeyCode.Q,
        Enum.KeyCode.ButtonB,
    },

    MobileButton = true,
    ButtonTitle = "Dash",

}, function(state, input)
    if state == Enum.UserInputState.Begin then
        print("Dash requested")
    end
end)
```

Run input examples from a LocalScript. Developers must implement their own validated client-server communication.

---

## API Reference

### CooldownManager

| Method | Description |
|---|---|
| `TryStart()` | Starts an available cooldown |
| `IsReady()` | Checks availability |
| `GetRemaining()` | Returns remaining seconds |
| `Reset()` | Resets an ability |
| `ClearPlayer()` | Removes player data |
| `ClearAll()` | Clears all cooldowns |

### HitboxSystem

| Method | Description |
|---|---|
| `GetDistance()` | Calculates distance |
| `InSphere()` | Checks spherical containment |
| `InBox()` | Checks box containment |
| `SweptSphere()` | Tests movement intersection |
| `SpheresOverlap()` | Checks sphere overlap |
| `ClosestPointOnSegment()` | Calculates nearest segment point |

### MovementController

| Method | Description |
|---|---|
| `Configure()` | Applies configuration |
| `Update()` | Updates movement state |
| `GetStamina()` | Returns stamina |
| `GetStaminaPercentage()` | Returns stamina percentage |
| `IsSprinting()` | Checks sprint state |
| `IsExhausted()` | Checks exhaustion |
| `TryConsume()` | Consumes stamina |
| `Restore()` | Restores stamina |
| `ClearPlayer()` | Removes player data |
| `ClearAll()` | Clears movement data |

### InputAdapter

| Method | Description |
|---|---|
| `Bind()` | Registers an action |
| `Unbind()` | Removes an action |
| `IsBound()` | Checks registration |
| `GetDevice()` | Identifies recent input |
| `HasTouch()` | Checks touchscreen availability |
| `HasGamepad()` | Checks gamepad availability |
| `HasKeyboard()` | Checks keyboard availability |
| `SetButtonPosition()` | Updates button position |
| `SetButtonTitle()` | Updates button title |
| `OnDeviceChanged()` | Listens for device changes |
| `UnbindAll()` | Removes all bindings |

### AbilityFramework

| Method | Description |
|---|---|
| `Register()` | Registers an ability |
| `Activate()` | Attempts activation |
| `Exists()` | Checks registration |
| `SetEnabled()` | Controls availability |
| `GetAbilities()` | Lists abilities |
| `GetCooldown()` | Retrieves cooldown |
| `Unregister()` | Removes an ability |
| `ClearPlayer()` | Cleans up player data |

---

## Architecture

The toolkit follows four primary development principles.

### Modularity

Components can be integrated individually, subject to their documented dependencies.

### Maintainability

Consistent naming conventions, type annotations and documented interfaces support long-term development.

### Extensibility

Custom callbacks and configuration parameters allow developers to implement their own gameplay mechanics.

### Accessibility

The project aims to provide reusable development resources to programmers regardless of experience, budget or team size.

---

## Security

Developers integrating this toolkit should:

- Validate client requests on the server.
- Enforce appropriate request rate limits.
- Validate ability ownership.
- Maintain authoritative gameplay state.
- Validate movement and targeting information.
- Avoid trusting client-provided gameplay values.
- Clean up disconnected player data.

The toolkit does not currently provide a complete anti-cheat or networking solution.

---

## Known Limitations

- Runtime validation is pending.
- Automated tests are not yet included.
- Cross-platform device testing is pending.
- MovementController requires an external update loop.
- Movement speeds must be applied by integrating developers.
- Ability execution errors do not automatically refund resources.
- Networking and persistent storage require separate implementation.

---

## Roadmap

### Phase 1 — Core Development

- [x] Cooldown management
- [x] Geometric hit detection
- [x] Movement management
- [x] Cross-platform input adapter
- [x] Ability framework
- [x] Initial documentation

### Phase 2 — Quality Assurance

- [ ] Automated unit tests
- [ ] Runtime validation
- [ ] Integration testing
- [ ] Multiplayer simulation
- [ ] Mobile compatibility testing
- [ ] Console compatibility testing
- [ ] Performance profiling

### Phase 3 — Developer Experience

- [ ] Example Roblox experience
- [ ] Contribution guidelines
- [ ] Expanded documentation
- [ ] Installation improvements
- [ ] Versioned releases

### Phase 4 — Potential Extensions

- [ ] Status effect management
- [ ] Resource management utilities
- [ ] Networking utilities
- [ ] Projectile simulation
- [ ] Animation management
- [ ] Debugging tools
- [ ] Visualisation utilities

Roadmap priorities may change based on testing and community feedback.

---

## Contributing

Community contributions are welcome.

1. Fork the repository.
2. Create a development branch.
3. Implement your changes.
4. Test your implementation.
5. Submit a pull request.

Please maintain consistent formatting, descriptive naming conventions and appropriate type annotations.

Include reproduction steps when reporting bugs.

- [Report a Bug](https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit/issues)
- [Submit a Pull Request](https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit/pulls)

---

## License

Distributed under the MIT License.

See [LICENSE](LICENSE) for additional information.

---

## Maintainer

### 0PB Labs

Independent software development focused on reusable gameplay systems, multiplayer infrastructure and open-source developer tools.

- GitHub: [@0PB-Labs](https://github.com/0PB-Labs)
- Repository: [Luau Multiplayer Toolkit](https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit)

---

**Developed and maintained by 0PB Labs.**

Built for the Roblox development community.
