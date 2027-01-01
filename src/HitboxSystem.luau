--!strict
-- Luau Multiplayer Toolkit
-- HitboxSystem
-- MIT License

local HitboxSystem = {}

-- Calculates distance between two positions.
function HitboxSystem.GetDistance(
    origin: Vector3,
    target: Vector3
): number
    return (target - origin).Magnitude
end

-- Checks whether a point is inside a sphere.
function HitboxSystem.InSphere(
    origin: Vector3,
    target: Vector3,
    radius: number
): boolean
    assert(
        radius >= 0 and radius < math.huge,
        "Radius must be finite and non-negative"
    )

    local offset = target - origin

    return offset:Dot(offset) <= radius * radius
end

-- Checks whether a point is inside a rotated box.
function HitboxSystem.InBox(
    boxCFrame: CFrame,
    size: Vector3,
    target: Vector3
): boolean
    assert(
        size.X >= 0 and
        size.Y >= 0 and
        size.Z >= 0,
        "Box dimensions must be non-negative"
    )

    local point = boxCFrame:PointToObjectSpace(target)
    local halfSize = size * 0.5

    return math.abs(point.X) <= halfSize.X
        and math.abs(point.Y) <= halfSize.Y
        and math.abs(point.Z) <= halfSize.Z
end

-- Finds the closest point on a movement segment.
function HitboxSystem.ClosestPointOnSegment(
    startPosition: Vector3,
    endPosition: Vector3,
    target: Vector3
): Vector3
    local segment = endPosition - startPosition
    local lengthSquared = segment:Dot(segment)

    if lengthSquared == 0 then
        return startPosition
    end

    local projection =
        (target - startPosition):Dot(segment)
        / lengthSquared

    local alpha = math.clamp(projection, 0, 1)

    return startPosition + segment * alpha
end

-- Checks a projectile's path against a sphere.
-- Helps detect hits between simulation updates.
function HitboxSystem.SweptSphere(
    previousPosition: Vector3,
    currentPosition: Vector3,
    targetPosition: Vector3,
    combinedRadius: number
): boolean
    local closest = HitboxSystem.ClosestPointOnSegment(
        previousPosition,
        currentPosition,
        targetPosition
    )

    return HitboxSystem.InSphere(
        closest,
        targetPosition,
        combinedRadius
    )
end

-- Checks whether two spheres overlap.
function HitboxSystem.SpheresOverlap(
    positionA: Vector3,
    radiusA: number,
    positionB: Vector3,
    radiusB: number
): boolean
    assert(
        radiusA >= 0 and radiusB >= 0,
        "Radii must be non-negative"
    )

    return HitboxSystem.InSphere(
        positionA,
        positionB,
        radiusA + radiusB
    )
end

return table.freeze(HitboxSystem)
