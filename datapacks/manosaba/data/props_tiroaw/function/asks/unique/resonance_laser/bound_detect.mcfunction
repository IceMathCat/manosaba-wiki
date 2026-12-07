
execute if entity @s[scores={stuck_timer=9..}] run return run kill @s
execute if entity @s[tag=search] run return run function props_tiroaw:effection/resonance_laser/bound/result_check
execute at @s unless block ~ ~-0.5 ~ air run return run function props_tiroaw:asks/unique/resonance_laser/search

scoreboard players add @s stuck_timer 1
execute unless score @s posX matches ..0 at @s positioned ~ ~-0.5 ~ unless block ~0.1 ~ ~ air run return run function props_tiroaw:effection/resonance_laser/bound/x
execute unless score @s posX matches 0.. at @s positioned ~ ~-0.5 ~ unless block ~-0.1 ~ ~ air run return run function props_tiroaw:effection/resonance_laser/bound/x
execute unless score @s posY matches ..0 at @s positioned ~ ~-0.5 ~ unless block ~ ~0.1 ~ air run return run function props_tiroaw:effection/resonance_laser/bound/y
execute unless score @s posY matches 0.. at @s positioned ~ ~-0.5 ~ unless block ~ ~-0.1 ~ air run return run function props_tiroaw:effection/resonance_laser/bound/y
execute unless score @s posZ matches ..0 at @s positioned ~ ~-0.5 ~ unless block ~ ~ ~0.1 air run return run function props_tiroaw:effection/resonance_laser/bound/z
execute unless score @s posZ matches 0.. at @s positioned ~ ~-0.5 ~ unless block ~ ~ ~-0.1 air run return run function props_tiroaw:effection/resonance_laser/bound/z
#execute at @s run playsound minecraft:entity.wind_charge.wind_burst
kill @s