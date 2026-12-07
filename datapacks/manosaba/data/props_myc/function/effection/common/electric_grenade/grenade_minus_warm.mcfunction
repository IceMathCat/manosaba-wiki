##自调用组件 2t

#sound reload
execute as @a[scores={electric_grenadeSoundT=0}] run scoreboard players operation @s electric_grenadeSoundT = @s electric_grenadeSound

#sound
execute as @a[scores={electric_grenadeSoundT=1}] at @s run playsound block.note_block.bit ambient @a ~ ~ ~ 2 2

#clear
execute as @a[scores={electric_grenadeT=2}] run clear @s heavy_core[custom_data~{electric_grenade:1b}]

#boom
execute as @a[scores={electric_grenadeT=1}] at @s run function props_myc:effection/common/electric_grenade/grenade_boom

#droptest
execute as @a[scores={electric_grenadeT=1..}] at @s as @n[type=item,nbt={Item:{components:{"minecraft:custom_data":{electric_grenade:1b}}}},distance=..3] run data merge entity @s {PickupDelay:0}
execute as @a[scores={electric_grenadeT=1..}] at @s as @n[type=item,nbt={Item:{components:{"minecraft:custom_data":{electric_grenade:1b}}}},distance=..3] run tp @s @p[scores={electric_grenadeT=1..}]

#score --
scoreboard players remove @a[scores={electric_grenadeT=1..}] electric_grenadeT 1
scoreboard players remove @a[scores={electric_grenadeSoundT=1..}] electric_grenadeSoundT 1
#自调用
execute if entity @a[scores={electric_grenadeT=1..}] run schedule function props_myc:effection/common/electric_grenade/grenade_minus_warm 2t