advancement revoke @s only props_tiroaw:energy_crystal

execute if items entity @s weapon.offhand minecraft:glowstone run return run function props_tiroaw:effection/energy_crystal/mainhand
execute unless items entity @s weapon.offhand minecraft:glowstone run return run function props_tiroaw:effection/energy_crystal/offhand