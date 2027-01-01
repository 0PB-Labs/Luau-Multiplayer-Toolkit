--!strict
-- Luau Multiplayer Toolkit
-- InputAdapter
-- MIT License

local ContextActionService =
    game:GetService("ContextActionService")

local UserInputService =
    game:GetService("UserInputService")

local RunService =
    game:GetService("RunService")

local InputAdapter = {}

export type InputBinding =
    Enum.KeyCode | Enum.UserInputType

export type ActionCallback = (
    state: Enum.UserInputState,
    input: InputObject
) -> ()

export type ActionConfig = {
    Inputs: {InputBinding},
    MobileButton: boolean?,
    ButtonTitle: string?,
    ButtonPosition: UDim2?,
    ConsumeInput: boolean?,
}

local registeredActions: {[string]: boolean} = {}

local PREFIX = "LuauToolkit_"

-- Ensures input operations run on the client.
local function assertClient()
    assert(
        RunService:IsClient(),
        "InputAdapter must run on the client"
    )
end

-- Identifies the most recently used input device.
function InputAdapter.GetDevice(): string
    assertClient()

    local input = UserInputService:GetLastInputType()

    if input == Enum.UserInputType.Touch then
        return "Mobile"
    end

    if string.match(input.Name, "^Gamepad") then
        return "Gamepad"
    end

    if input == Enum.UserInputType.Keyboard
        or string.match(input.Name, "^Mouse") then
        return "KeyboardMouse"
    end

    return "Unknown"
end

-- Checks touchscreen availability.
function InputAdapter.HasTouch(): boolean
    assertClient()
    return UserInputService.TouchEnabled
end

-- Checks gamepad availability.
function InputAdapter.HasGamepad(): boolean
    assertClient()
    return UserInputService.GamepadEnabled
end

-- Checks keyboard availability.
function InputAdapter.HasKeyboard(): boolean
    assertClient()
    return UserInputService.KeyboardEnabled
end

-- Removes an existing action binding.
function InputAdapter.Unbind(actionName: string)
    assertClient()

    if registeredActions[actionName] then
        ContextActionService:UnbindAction(
            PREFIX .. actionName
        )

        registeredActions[actionName] = nil
    end
end

-- Registers a cross-platform action.
function InputAdapter.Bind(
    actionName: string,
    config: ActionConfig,
    callback: ActionCallback
)
    assertClient()

    assert(
        #actionName > 0,
        "Action name cannot be empty"
    )

    assert(
        #config.Inputs > 0,
        "At least one input is required"
    )

    InputAdapter.Unbind(actionName)

    local fullName = PREFIX .. actionName

    local function handleInput(
        _name: string,
        state: Enum.UserInputState,
        input: InputObject
    ): Enum.ContextActionResult

        callback(state, input)

        if config.ConsumeInput then
            return Enum.ContextActionResult.Sink
        end

        return Enum.ContextActionResult.Pass
    end

    ContextActionService:BindAction(
        fullName,
        handleInput,
        config.MobileButton == true,
        table.unpack(config.Inputs)
    )

    registeredActions[actionName] = true

    if config.MobileButton then
        ContextActionService:SetTitle(
            fullName,
            config.ButtonTitle or actionName
        )

        if config.ButtonPosition then
            ContextActionService:SetPosition(
                fullName,
                config.ButtonPosition
            )
        end
    end
end

-- Checks whether an action is registered.
function InputAdapter.IsBound(
    actionName: string
): boolean
    return registeredActions[actionName] == true
end

-- Updates a mobile button position.
function InputAdapter.SetButtonPosition(
    actionName: string,
    position: UDim2
)
    assertClient()

    if registeredActions[actionName] then
        ContextActionService:SetPosition(
            PREFIX .. actionName,
            position
        )
    end
end

-- Updates a mobile button title.
function InputAdapter.SetButtonTitle(
    actionName: string,
    title: string
)
    assertClient()

    if registeredActions[actionName] then
        ContextActionService:SetTitle(
            PREFIX .. actionName,
            title
        )
    end
end

-- Listens for input device changes.
-- Disconnect the returned connection when finished.
function InputAdapter.OnDeviceChanged(
    callback: (string) -> ()
): RBXScriptConnection
    assertClient()

    local previousDevice = InputAdapter.GetDevice()

    return UserInputService.LastInputTypeChanged:Connect(
        function()
            local device = InputAdapter.GetDevice()

            if device ~= previousDevice then
                previousDevice = device
                callback(device)
            end
        end
    )
end

-- Removes all actions registered by this module.
function InputAdapter.UnbindAll()
    assertClient()

    for actionName in pairs(registeredActions) do
        ContextActionService:UnbindAction(
            PREFIX .. actionName
        )
    end

    table.clear(registeredActions)
end

return table.freeze(InputAdapter)
