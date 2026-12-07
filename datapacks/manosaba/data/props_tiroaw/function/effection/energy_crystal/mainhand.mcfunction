
execute if items entity @s weapon.mainhand minecraft:copper_bulb run return run \
item modify entity @s weapon.mainhand {\
    "function":"set_damage",\
    "damage":0.5,\
    "add":true\
}

execute if items entity @s weapon.mainhand minecraft:oxidized_copper_bulb run return run \
item modify entity @s weapon.mainhand {\
    "function":"set_damage",\
    "damage":0.5,\
    "add":true\
}

execute if items entity @s weapon.mainhand minecraft:oxidized_copper_bulb run return run \
item modify entity @s weapon.mainhand {\
    "function":"set_damage",\
    "damage":0.5,\
    "add":true\
}

execute if items entity @s weapon.mainhand minecraft:redstone_torch run return run \
item modify entity @s weapon.mainhand {\
    "function":"set_damage",\
    "damage":0.05,\
    "add":true\
}

tellraw @s {"text":"请将可充能物品放在副手",color:red}
function props_tiroaw:give/common/green/energy_crystal