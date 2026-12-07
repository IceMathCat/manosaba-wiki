$execute as @a[scores={num=$(tracking_temp)}] run tag @s add tracking_target
#execute store result storage props_rain:compass xyz[0] int 1 run data get entity @n[tag=tracking_target] Pos[0] 1
#execute store result storage props_rain:compass xyz[1] int 1 run data get entity @n[tag=tracking_target] Pos[1] 1
#execute store result storage props_rain:compass xyz[2] int 1 run data get entity @n[tag=tracking_target] Pos[2] 1

execute store result storage props_rain:compass x int 1 run data get entity @n[tag=tracking_target] Pos[0] 1
execute store result storage props_rain:compass y int 1 run data get entity @n[tag=tracking_target] Pos[1] 1
execute store result storage props_rain:compass z int 1 run data get entity @n[tag=tracking_target] Pos[2] 1

data modify storage props_rain:compass xyz set value []
data modify storage props_rain:compass xyz append from storage props_rain:compass x
data modify storage props_rain:compass xyz append from storage props_rain:compass y
data modify storage props_rain:compass xyz append from storage props_rain:compass z

scoreboard players set @s compass_cd 120

schedule function props_rain:effection/compass/modify 2t replace