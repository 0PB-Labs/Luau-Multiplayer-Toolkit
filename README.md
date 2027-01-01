![0PB Labs - Luau Multiplayer Toolkit](./banner.jpg)
# Luau Multiplayer Toolkit

![Language](https://img.shields.io/badge/Language-Luau-00A2FF)
![Platform](https://img.shields.io/badge/Platform-Roblox-red)
![License](https://img.shields.io/badge/License-MIT-green)
![Status](https://img.shields.io/badge/Status-Experimental-orange)
![Modules](https://img.shields.io/badge/Modules-5-blueviolet)
![Test Cases](https://img.shields.io/badge/Test%20Cases-21-blue)
![Contributions](https://img.shields.io/badge/Contributions-Welcome-brightgreen)

An open-source collection of modular Luau utilities designed to simplify multiplayer game development on Roblox.

Developed and maintained by [0PB Labs](https://github.com/0PB-Labs).

[Documentation](#installation) •
[Source Code](src) •
[Test Suite](tests) •
[Contributing](CONTRIBUTING.md) •
[Report a Bug](https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit/issues/new/choose) •
[Roadmap](#development-roadmap)

---

> [!IMPORTANT]
> This toolkit is currently in experimental development.
> Five core modules and 21 automated test cases have been
> written. Runtime verification, multiplayer integration
> testing and cross-platform validation remain pending.

---

## Table of Contents

- [Overview](#overview)
- [Project Objectives](#project-objectives)
- [Features](#features)
- [Modules](#modules)
- [Repository Structure](#repository-structure)
- [Installation](#installation)
- [Quick Start](#quick-start)
- [Usage Examples](#usage-examples)
- [Configuration](#configuration)
- [API Reference](#api-reference)
- [Architecture](#architecture)
- [Testing](#testing)
- [Security Considerations](#security-considerations)
- [Known Limitations](#known-limitations)
- [Development Roadmap](#development-roadmap)
- [Contributing](#contributing)
- [Community Support](#community-support)
- [License](#license)
- [Maintainer](#maintainer)

---

## Overview

Luau Multiplayer Toolkit provides reusable gameplay
components for developers building multiplayer experiences
within the Roblox ecosystem.

Multiplayer development frequently involves implementing
similar systems across multiple projects, including
cooldowns, movement mechanics, ability management,
collision calculations and cross-platform controls.

This project aims to reduce repetitive development work
by providing accessible, configurable and documented
implementations of these systems.

The toolkit is intended for:

- Independent game developers
- Roblox development teams
- Multiplayer gameplay programmers
- Developers learning Luau
- Open-source contributors
- Students exploring game development

---

## Project Objectives

The long-term objectives of this project are to:

- Reduce repetitive gameplay programming.
- Encourage maintainable software architecture.
- Improve accessibility to multiplayer development tools.
- Provide reusable and configurable gameplay components.
- Encourage community-driven development.
- Expand access to documented Luau implementations.
- Support development across multiple input platforms.

---

## Features

### Gameplay Systems

- Configurable ability management
- Independent player cooldowns
- Stamina consumption and regeneration
- Sprinting and exhaustion mechanics
- Custom activation conditions
- Resource consumption
- Ability registration and removal

### Geometric Calculations

- Spherical hit detection
- Oriented bounding box calculations
- Swept sphere intersection
- Sphere overlap detection
- Closest-point calculations
- Distance measurements

### Input Management

- Keyboard and mouse bindings
- Gamepad input handling
- Touchscreen action buttons
- Dynamic input device detection
- Runtime action rebinding
- Customisable mobile button placement

### Developer Experience

- Modular architecture
- Strict Luau type annotations
- Documented public interfaces
- Configurable gameplay parameters
- Automated test suite
- Contribution guidelines
- Structured issue templates
- No external package dependencies

---

## Modules

| Module | Purpose | Environment |
|---|---|---|
| [AbilityFramework](src/AbilityFramework.luau) | Ability registration and execution | Server |
| [CooldownManager](src/CooldownManager.luau) | Cooldown tracking | Server recommended |
| [HitboxSystem](src/HitboxSystem.luau) | Geometric hit detection | Shared |
| [InputAdapter](src/InputAdapter.luau) | Cross-platform controls | Client |
| [MovementController](src/MovementController.luau) | Movement and stamina | Server recommended |

### AbilityFramework

A configurable framework for registering, managing
and executing gameplay abilities.

Capabilities include:

- Dynamic ability registration
- Custom activation requirements
- Automatic cooldown enforcement
- Stamina consumption
- Duplicate activation prevention
- Protected callback execution
- Runtime enabling and disabling
- Structured activation results
- Disconnected player cleanup

Dependencies:

- CooldownManager
- MovementController

[View source](src/AbilityFramework.luau)

### CooldownManager

A lightweight utility for managing independent ability
cooldowns across multiple players.

Cooldowns are evaluated using elapsed time without
requiring a dedicated update loop.

Capabilities include:

- Independent player cooldowns
- Automatic expiry checks
- Remaining duration calculations
- Individual ability resets
- Global cooldown resets
- Duration validation
- Player data cleanup

[View source](src/CooldownManager.luau)

### HitboxSystem

A collection of mathematical utilities for geometric
intersection calculations and hit detection.

Capabilities include:

- Spherical containment
- Rotated bounding box containment
- Sphere overlap calculations
- Swept sphere detection
- Closest-point calculations
- Distance measurements

Swept sphere calculations can help detect intersections
between simulation updates when testing a moving
projectile against a stationary spherical target.

[View source](src/HitboxSystem.luau)

### InputAdapter

A unified input management interface built around
Roblox ContextActionService and UserInputService.

Capabilities include:

- Keyboard and mouse controls
- Gamepad support
- Touchscreen action buttons
- Dynamic device detection
- Configurable button positioning
- Runtime action rebinding
- Configurable input consumption
- Action cleanup

[View source](src/InputAdapter.luau)

### MovementController

A configurable movement state management module that
calculates desired movement speeds and tracks stamina.

Capabilities include:

- Sprinting mechanics
- Time-based stamina consumption
- Automatic stamina regeneration
- Exhaustion thresholds
- Configurable movement speeds
- Custom action stamina costs
- Stamina percentage calculations
- Independent player movement states

[View source](src/MovementController.luau)

---

## Repository Structure

```text
Luau-Multiplayer-Toolkit/
├── .github/
│   └── ISSUE_TEMPLATE/
│       ├── bug_report.md
│       └── feature_request.md
├── src/
│   ├── AbilityFramework.luau
│   ├── CooldownManager.luau
│   ├── HitboxSystem.luau
│   ├── InputAdapter.luau
│   └── MovementController.luau
├── tests/
│   └── ToolkitTests.server.luau
├── .gitignore
├── CONTRIBUTING.md
├── LICENSE
└── README.md
```

| Directory | Description |
|---|---|
| `src/` | Core gameplay modules |
| `tests/` | Automated test scripts |
| `.github/` | Repository and issue templates |
| `CONTRIBUTING.md` | Contribution procedures |
| `LICENSE` | MIT License |
| `README.md` | Project documentation |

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

### Download Repository

Alternatively, download the repository directly.

[Download ZIP](https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit/archive/refs/heads/main.zip)

### Manual Installation

1. Download or clone this repository.
2. Open your experience in Roblox Studio.
3. Create a folder named MultiplayerToolkit inside ServerScriptService.
4. Create ModuleScripts for the server-side components.
5. Copy the corresponding source code into each ModuleScript.
6. Place InputAdapter inside ReplicatedStorage.
7. Place HitboxSystem inside ReplicatedStorage if shared access is required.
8. Create your integration scripts.

### Recommended Roblox Studio Structure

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

ModuleScript names should exclude the `.luau` extension.

AbilityFramework requires CooldownManager and
MovementController to exist within the same folder.

---

## Quick Start

The following example demonstrates a basic cooldown
implementation inside a server Script.

```lua
local ServerScriptService =
    game:GetService("ServerScriptService")

local Toolkit =
    ServerScriptService.MultiplayerToolkit

local Cooldowns = require(
    Toolkit.CooldownManager
)

local userId = 12345

local activated = Cooldowns.TryStart(
    userId,
    "Dash",
    3
)

if activated then
    print("Dash activated")
else
    print("Ability currently unavailable")
end
```

The cooldown manager tracks availability independently
for each player and ability combination.

---

## Usage Examples

The following examples demonstrate intended usage.
Runtime validation is pending.

### Checking Remaining Cooldown

```lua
local Toolkit =
    game.ServerScriptService.MultiplayerToolkit

local Cooldowns = require(
    Toolkit.CooldownManager
)

local remaining = Cooldowns.GetRemaining(
    12345,
    "Dash"
)

print("Remaining seconds:", remaining)
```

### Spherical Hit Detection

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

print("Target detected:", detected)
```

### Rotated Box Detection

```lua
local Hitbox = require(
    game.ReplicatedStorage.HitboxSystem
)

local box =
    CFrame.new(0, 5, 0)
    * CFrame.Angles(0, math.rad(45), 0)

local size = Vector3.new(10, 6, 4)

local detected = Hitbox.InBox(
    box,
    size,
    Vector3.new(1, 5, 1)
)

print("Inside box:", detected)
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

print("Projectile intersection:", hit)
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

        -- Implement custom gameplay logic here.
    end,
})
```

### Ability Activation

The following function can be added to the same server
Script after registering the ability.

```lua
local function activateDash(player)
    local success, result =
        Abilities.Activate(player, "Dash")

    if success then
        print("Activation successful")
    else
        warn("Activation rejected:", result)
    end
end
```

Call this function with a valid Player instance after
performing any required permission and gameplay checks.

### Stamina Consumption

```lua
local Toolkit =
    game.ServerScriptService.MultiplayerToolkit

local Movement = require(
    Toolkit.MovementController
)

local userId = 12345

local success = Movement.TryConsume(
    userId,
    20
)

if success then
    print("Action performed")
end

print(Movement.GetStamina(userId))
```

### Cross-Platform Controls

Place this example inside a LocalScript.

```lua
local ReplicatedStorage =
    game:GetService("ReplicatedStorage")

local Input = require(
    ReplicatedStorage.InputAdapter
)

Input.Bind("Dash", {
    Inputs = {
        Enum.KeyCode.Q,
        Enum.KeyCode.ButtonB,
    },

    MobileButton = true,
    ButtonTitle = "Dash",

    ButtonPosition =
        UDim2.fromScale(0.7, 0.5),

}, function(state, input)
    if state == Enum.UserInputState.Begin then
        print("Dash requested")
    end
end)
```

Developers must implement their own validated
client-server communication for gameplay actions.

---

## Configuration

### Default Movement Settings

| Parameter | Default | Description |
|---|---:|---|
| WalkSpeed | 16 | Standard movement speed |
| SprintSpeed | 24 | Sprint movement speed |
| MaxStamina | 100 | Maximum stamina |
| DrainRate | 15 | Stamina consumed per second |
| RegenRate | 10 | Stamina restored per second |
| RecoveryThreshold | 25 | Stamina required to recover from exhaustion |

### Custom Movement Configuration

```lua
local Toolkit =
    game.ServerScriptService.MultiplayerToolkit

local Movement = require(
    Toolkit.MovementController
)

Movement.Configure({
    WalkSpeed = 16,
    SprintSpeed = 28,
    MaxStamina = 120,
    DrainRate = 18,
    RegenRate = 12,
    RecoveryThreshold = 30,
})
```

Movement configuration applies to the module's shared
player state within the current execution environment.

### Ability Configuration

| Parameter | Type | Required |
|---|---|---|
| Cooldown | number | Yes |
| StaminaCost | number | Yes |
| Execute | function | Yes |
| CanActivate | function | No |

### Input Configuration

| Parameter | Type | Required |
|---|---|---|
| Inputs | table | Yes |
| MobileButton | boolean | No |
| ButtonTitle | string | No |
| ButtonPosition | UDim2 | No |
| ConsumeInput | boolean | No |

---

## API Reference

### CooldownManager

| Method | Description |
|---|---|
| `TryStart()` | Attempts to start a cooldown |
| `IsReady()` | Checks ability availability |
| `GetRemaining()` | Returns remaining seconds |
| `Reset()` | Resets an individual cooldown |
| `ClearPlayer()` | Removes player cooldown data |
| `ClearAll()` | Removes all cooldown data |

### HitboxSystem

| Method | Description |
|---|---|
| `GetDistance()` | Calculates distance |
| `InSphere()` | Tests spherical containment |
| `InBox()` | Tests oriented box containment |
| `SweptSphere()` | Tests movement path intersection |
| `SpheresOverlap()` | Checks sphere overlap |
| `ClosestPointOnSegment()` | Calculates nearest segment point |

### MovementController

| Method | Description |
|---|---|
| `Configure()` | Applies movement configuration |
| `Update()` | Updates stamina and calculates speed |
| `GetStamina()` | Returns current stamina |
| `GetStaminaPercentage()` | Returns stamina percentage |
| `IsSprinting()` | Checks sprinting state |
| `IsExhausted()` | Checks exhaustion state |
| `TryConsume()` | Attempts stamina consumption |
| `Restore()` | Restores stamina |
| `ClearPlayer()` | Removes player movement data |
| `ClearAll()` | Clears all movement data |

### InputAdapter

| Method | Description |
|---|---|
| `Bind()` | Registers an action |
| `Unbind()` | Removes an action |
| `IsBound()` | Checks action registration |
| `GetDevice()` | Identifies recent input type |
| `HasTouch()` | Checks touchscreen availability |
| `HasGamepad()` | Checks gamepad availability |
| `HasKeyboard()` | Checks keyboard availability |
| `SetButtonPosition()` | Updates mobile button position |
| `SetButtonTitle()` | Updates mobile button title |
| `OnDeviceChanged()` | Registers a device change listener |
| `UnbindAll()` | Removes registered bindings |

### AbilityFramework

| Method | Description |
|---|---|
| `Register()` | Registers an ability |
| `Activate()` | Attempts ability activation |
| `Exists()` | Checks ability registration |
| `SetEnabled()` | Controls ability availability |
| `GetAbilities()` | Lists registered abilities |
| `GetCooldown()` | Retrieves remaining cooldown |
| `Unregister()` | Removes an ability |
| `ClearPlayer()` | Cleans up player data |

### Ability Activation Results

| Result | Meaning |
|---|---|
| `Activated` | Ability execution completed |
| `UnknownAbility` | Ability does not exist |
| `InvalidPlayer` | Player is unavailable |
| `Disabled` | Ability is disabled |
| `AlreadyActive` | Ability execution is in progress |
| `OnCooldown` | Cooldown remains active |
| `InsufficientStamina` | Stamina requirement is unmet |
| `ConditionError` | Activation condition raised an error |
| `ConditionNotMet` | Activation condition returned false |
| `ActivationCancelled` | Activation became invalid |
| `ExecutionError` | Execution callback raised an error |

---

## Architecture

### Module Dependencies

```mermaid
flowchart TD
    A[Server Gameplay Scripts] --> B[AbilityFramework]
    B --> C[CooldownManager]
    B --> D[MovementController]
    A --> E[HitboxSystem]
    F[Client Gameplay Scripts] --> G[InputAdapter]
    F --> E
```

### Modularity

Developers can select individual components according
to their requirements and documented dependencies.

### Maintainability

Descriptive function names, type annotations and
documented interfaces support long-term maintenance.

### Extensibility

Custom callbacks and configuration parameters allow
developers to implement their own gameplay mechanics.

### Accessibility

The project aims to make reusable multiplayer
development tools available to programmers regardless
of experience level, team size or budget.

---

## Testing

The repository includes an initial automated test suite
containing 21 test cases across four core modules.

[View automated test suite](tests/ToolkitTests.server.luau)

### Test Coverage Overview

| Module | Test Cases | Execution Status |
|---|---:|---|
| CooldownManager | 6 | Pending |
| HitboxSystem | 6 | Pending |
| MovementController | 6 | Pending |
| AbilityFramework | 3 | Pending |
| InputAdapter | 0 | Planned |
| **Total** | **21** | **Pending** |

### Included Test Scenarios

#### CooldownManager

- Initial ability availability
- Cooldown activation
- Duplicate cooldown prevention
- Independent player cooldowns
- Cooldown resets
- Invalid duration rejection

#### HitboxSystem

- Sphere intersection
- Outside sphere rejection
- Sphere boundary detection
- Box intersection
- Swept projectile detection
- Zero-length segment handling

#### MovementController

- Initial stamina
- Stamina consumption
- Insufficient stamina rejection
- Stamina restoration
- Sprint speed calculation
- Exhaustion detection

#### AbilityFramework

- Ability registration
- Duplicate registration rejection
- Ability removal

### Running Tests

1. Create an isolated Roblox Studio experience.
2. Install the toolkit using the recommended structure.
3. Keep the default movement configuration.
4. Create a server Script inside ServerScriptService.
5. Copy the contents of ToolkitTests.server.luau into the Script.
6. Start a Studio play session.
7. Review the Output window for individual results.

The test suite reports successful and failed assertions
and raises an error if any scheduled test fails.

> [!NOTE]
> The number of written test cases does not represent
> verified functionality or a measured code coverage
> percentage. Execution results remain pending.

### Planned Testing

- Client-side input simulation
- Multiplayer integration tests
- Ability execution tests
- Cooldown expiry tests
- Stamina regeneration tests
- Rotated hitbox validation
- Performance benchmarks
- Memory usage monitoring
- Physical device testing

---

## Security Considerations

Developers integrating this toolkit should:

- Validate client requests on the server.
- Enforce appropriate request rate limits.
- Validate ability ownership and permissions.
- Maintain authoritative gameplay state.
- Validate targeting and movement information.
- Reject invalid client-provided values.
- Avoid trusting client-reported cooldowns.
- Clean up disconnected player data.
- Keep confidential information out of source files.

The toolkit does not provide a complete networking,
anti-cheat or exploit prevention solution.

Developers remain responsible for securing their
individual gameplay implementations.

---

## Known Limitations

- Runtime verification remains pending.
- Cross-platform validation remains pending.
- Automated InputAdapter tests have yet to be added.
- Multiplayer behaviour requires integration testing.
- Performance benchmarks have yet to be established.
- MovementController requires an external update loop.
- Calculated movement speeds must be applied by developers.
- Ability execution errors do not automatically refund resources.
- Networking requires a separate implementation.
- Persistent player data storage is not included.
- Geometric calculations do not automatically query Workspace.
- Input device event connections require appropriate cleanup.

---

## Development Roadmap

### Phase 1 — Core Development

- [x] Cooldown management
- [x] Geometric hit detection
- [x] Movement state management
- [x] Cross-platform input adapter
- [x] Modular ability framework
- [x] Initial API documentation
- [x] Installation instructions
- [x] Usage examples

### Phase 2 — Quality Assurance

- [x] Initial automated test suite
- [x] Cooldown test cases
- [x] Hit detection test cases
- [x] Movement test cases
- [x] Ability registration test cases
- [ ] Runtime verification
- [ ] Client input test cases
- [ ] Multiplayer integration testing
- [ ] Mobile device validation
- [ ] Console device validation
- [ ] Performance profiling
- [ ] Memory usage analysis

### Phase 3 — Developer Experience

- [x] Contribution guidelines
- [x] Bug reporting template
- [x] Feature request template
- [x] Repository structure documentation
- [x] Configuration documentation
- [ ] Example Roblox experience
- [ ] Continuous integration
- [ ] Automated static analysis
- [ ] Versioned releases
- [ ] Changelog management
- [ ] Package manager support

### Phase 4 — Potential Extensions

- [ ] Status effect management
- [ ] Resource management utilities
- [ ] Networking helpers
- [ ] Projectile simulation
- [ ] Animation management
- [ ] Debugging utilities
- [ ] Hitbox visualisation
- [ ] Attribute management
- [ ] Event management utilities
- [ ] Additional gameplay examples

Roadmap items and priorities are subject to change
based on testing, technical requirements and community
feedback.

---

## Contributing

Contributions from developers of all experience levels
are welcome.

### Ways to Contribute

- Report unexpected behaviour.
- Improve existing documentation.
- Expand automated test coverage.
- Suggest new gameplay utilities.
- Review existing implementations.
- Improve performance.
- Validate cross-platform compatibility.
- Submit bug fixes.

### Getting Started

1. Fork the repository.
2. Create a dedicated development branch.
3. Implement your changes.
4. Test your implementation.
5. Update relevant documentation.
6. Submit a pull request.

Please maintain consistent formatting, descriptive
naming conventions and appropriate type annotations.

Read the full [Contribution Guidelines](CONTRIBUTING.md)
before submitting significant changes.

---

## Community Support

### Bug Reports

Use the dedicated bug reporting template to provide
reproduction steps, expected behaviour, actual behaviour
and relevant environment information.

[Report a Bug](https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit/issues/new?template=bug_report.md)

### Feature Requests

Feature proposals should describe the problem being
addressed, the proposed implementation and potential
benefits for other developers.

[Request a Feature](https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit/issues/new?template=feature_request.md)

### Pull Requests

Community improvements and documentation contributions
can be submitted through pull requests.

[View Pull Requests](https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit/pulls)

### Useful Links

| Resource | Link |
|---|---|
| Source Code | [Browse Modules](src) |
| Automated Tests | [Browse Tests](tests) |
| Contribution Guidelines | [Read Guidelines](CONTRIBUTING.md) |
| Issues | [View Issues](https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit/issues) |
| Pull Requests | [View Pull Requests](https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit/pulls) |
| Releases | [View Releases](https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit/releases) |

---

## License

This project is distributed under the MIT License.

The license permits use, modification and distribution,
including commercial use, subject to its terms.

See the [LICENSE](LICENSE) file for complete details.

---

## Maintainer

### 0PB Labs

Independent software development focused on reusable
gameplay systems, multiplayer infrastructure and
open-source developer tools.

- **GitHub:** [@0PB-Labs](https://github.com/0PB-Labs)
- **Repository:** [Luau Multiplayer Toolkit](https://github.com/0PB-Labs/Luau-Multiplayer-Toolkit)
- **Primary Language:** Luau
- **Development Platform:** Roblox Studio
- **License:** MIT

---

## Support the Project

If you find this toolkit useful, consider:

- Starring the repository.
- Sharing it with other developers.
- Reporting bugs.
- Suggesting improvements.
- Contributing code or documentation.

---

**Developed and maintained by 0PB Labs.**

Built for the Roblox development community.
