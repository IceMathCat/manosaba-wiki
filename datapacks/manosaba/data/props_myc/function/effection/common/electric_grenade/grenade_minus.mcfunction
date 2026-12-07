##自调用组件 2t

#sound reload
execute as @e[type=item,tag=electric_grenade,scores={electric_grenadeSoundT=0}] run data merge entity @s {Glowing:0b}
execute as @e[type=item,tag=electric_grenade,scores={electric_grenadeSoundT=0}] run scoreboard players operation @s electric_grenadeSoundT = @s electric_grenadeSound

#sound
execute as @e[type=item,tag=electric_grenade,scores={electric_grenadeT=20}] as @s at @s run playsound minecraft:block.portal.trigger ambient @a ~ ~ ~ 2 2
execute as @e[type=item,tag=electric_grenade,scores={electric_grenadeSoundT=1}] at @s run playsound block.note_block.bit ambient @a ~ ~ ~ 2 2
execute as @e[type=item,tag=electric_grenade,scores={electric_grenadeSoundT=1}] run data merge entity @s {Glowing:1b}

#ready particle
execute as @e[type=item,tag=electric_grenade,scores={electric_grenadeT=..20,electric_grenadeSoundT=1}] run function props_myc:effection/common/electric_grenade/grenade_ready_boom

#boom
execute as @e[type=item,tag=electric_grenade,scores={electric_grenadeT=1}] at @s run function props_myc:effection/common/electric_grenade/grenade_boom

#score --
scoreboard players remove @e[type=item,tag=electric_grenade,scores={electric_grenadeT=1..}] electric_grenadeT 1
scoreboard players remove @e[type=item,tag=electric_grenade,scores={electric_grenadeSoundT=1..}] electric_grenadeSoundT 1
#自调用
execute if entity @e[type=item,tag=electric_grenade,scores={electric_grenadeT=1..}] run schedule function props_myc:effection/common/electric_grenade/grenade_minus 2t