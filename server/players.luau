-- bring and goto. These move players, so they run on the host.

-- A free spot next to somebody: no wall in between, and a floor below. The first try is where they look.
local function Beside(p, who)
    local at, look = p:GetOrigin(), p:GetForward()
    local yaw = math.atan2(look.y, look.x)
    for i = 0, 7 do
        local a = yaw + (i + 1) // 2 * (if i % 2 == 0 then 1 else -1) * math.pi / 4
        local side = Vector(math.cos(a), math.sin(a), 0)
        local spot = at + side * 110
        local wall = TraceEntity(at, at + side * 160, { p, who }).hit
        if not wall and TraceEntity(spot, spot - Vector(0, 0, 200), { p, who }).hit then
            return spot
        end
    end
    return at
end

local function Move(who, to)
    who:SetOrigin(Beside(to, who) + Vector(0, 0, 5))
    who:SetVelocity(Vector())
end

local function Add(name, help, fn)
    AddAdminCommand(name, function(player, args)
        if args == "" then
            player:Print(name .. " <player>")
            return
        end
        local other = FindPlayer(args)
        if not other then
            player:Print("No single player matches " .. args)
        elseif other.id == player.id then
            player:Print("That is you")
        elseif not player:IsAlive() or not other:IsAlive() then
            player:Print("Both of you have to be alive")
        else
            fn(player, other)
        end
    end, help)
end
Add("bring", "bring <player>: move a player to you", function(player, other)
    Move(other, player)
end)
Add("goto", "goto <player>: go to a player", function(player, other)
    Move(player, other)
end)
