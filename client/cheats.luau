-- The cheats themselves are part of Unchained and only work in games you host. This adds them to the console, and to chat as !name.
local cheats = {
    noclip = "Fly through walls",
    god = "Take no damage",
    notarget = "Zombies ignore you",
    infinite_ammo = "Unlimited ammo",
    infinite_stamina = "Unlimited stamina",
    heal = "heal [amount]",
    health = "health <amount>",
    stamina = "stamina <amount>",
    hurtme = "hurtme <amount>",
    kill = "Die",
    revive = "Get up",
    cure = "Remove infection",
    give = "give <item>",
    timescale = "timescale <0.05-10>",
    setpos = "setpos <x> <y> <z>",
}
for name, help in cheats do
    AddCommand(name, function(player, args)
        Cheat(name, args)
    end, help)
end
