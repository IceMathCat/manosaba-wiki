advancement revoke @s only props_tiroaw:resonance_laser

execute as @s at @s run playsound props:guntrigger ambient @a ~ ~ ~ 0.5

execute if items entity @s weapon.mainhand redstone_torch[item_model="manosaba:resonance_laser"] run return run function props_tiroaw:effection/resonance_laser/mainhand
execute if items entity @s weapon.offhand redstone_torch[item_model="manosaba:resonance_laser"] run return run function props_tiroaw:effection/resonance_laser/offhand
#say trigger